import 'dart:convert';

import 'package:file_picker/file_picker.dart';

import 'ai/chat.dart' as open_router;
import 'talktodocuments/document_context.dart';

enum DocumentAction { summary, multipleChoice, essay, combined, flashCards }

class FlashCardData {
  const FlashCardData({required this.question, required this.answer});

  final String question;
  final String answer;
}

class QuizData {
  const QuizData({
    required this.question,
    required this.options,
    required this.answer,
    required this.essayQuestion,
    required this.essayAnswer,
  });

  final String question;
  final List<String> options;
  final String answer;
  final String essayQuestion;
  final String essayAnswer;
}

Future<PlatformFile?> pickDocument() async {
  final files = await FilePicker.pickFiles(
    type: FileType.custom,
    allowedExtensions: ['pdf', 'docx'],
  );
  return files.isEmpty ? null : files.first;
}

Future<Object> generateDocumentAction(
  PlatformFile file,
  DocumentAction action, {
  int questionCount = 20,
}) async {
  final documentText = limitDocumentContext(await extractDocumentText(file));
  if (documentText.isEmpty) {
    throw StateError('The selected document has no readable text.');
  }

  final response = await open_router.getDocumentTaskResponse(
    documentText: documentText,
    taskInstructions: _instructions(action, questionCount),
  );
  final decoded = _decodeJson(response);

  switch (action) {
    case DocumentAction.summary:
      final summary = decoded['summary'];
      if (summary is! String || summary.trim().isEmpty) {
        throw const FormatException('The summary response was invalid.');
      }
      return summary.trim();
    case DocumentAction.multipleChoice:
      return _decodeMultipleChoiceQuestions(decoded, questionCount);
    case DocumentAction.essay:
      return _decodeEssayQuestions(decoded, questionCount);
    case DocumentAction.combined:
      return _decodeCombinedQuestions(decoded, questionCount);
    case DocumentAction.flashCards:
      final cards = decoded['flashCards'];
      if (cards is! List || cards.isEmpty) {
        throw const FormatException('The flash card response was invalid.');
      }
      return cards
          .map((card) {
            if (card is! Map) {
              throw const FormatException('A flash card response was invalid.');
            }
            return FlashCardData(
              question: _requiredString(card, 'question'),
              answer: _requiredString(card, 'answer'),
            );
          })
          .toList(growable: false);
  }
}

String _instructions(DocumentAction action, int questionCount) {
  switch (action) {
    case DocumentAction.summary:
      return 'Create a clear, well-organized summary of the document. '
          'Return JSON: {"summary":"..."}';
    case DocumentAction.multipleChoice:
      return 'Create exactly $questionCount multiple-choice questions from the '
          'document. '
          'Return JSON with a questions array. Each item has question, options '
          '(an array of exactly four strings), and answer (the exact correct '
          'option).';
    case DocumentAction.essay:
      return 'Create exactly $questionCount essay questions from the document. '
          'Return '
          'JSON with a questions array. Each item has question and answer.';
    case DocumentAction.combined:
      return 'Create exactly $questionCount combined quiz items from the '
          'document. '
          'Return JSON with a questions array. Each item has question, options '
          '(an array of exactly four strings), answer (the exact correct '
          'option), essayQuestion, and essayAnswer.';
    case DocumentAction.flashCards:
      return 'Create 10 concise flash cards from the document. Return JSON '
          '{"flashCards":[{"question":"...","answer":"..."}]}';
  }
}

List<QuizData> _decodeMultipleChoiceQuestions(
  Map<String, dynamic> decoded,
  int questionCount,
) {
  return _decodeQuestionList(decoded)
      .map((item) {
        return QuizData(
          question: _requiredString(item, 'question'),
          options: _requiredStringList(item, 'options'),
          answer: _requiredString(item, 'answer'),
          essayQuestion: '',
          essayAnswer: '',
        );
      })
      .toList(growable: false);
}

List<QuizData> _decodeEssayQuestions(
  Map<String, dynamic> decoded,
  int questionCount,
) {
  return _decodeQuestionList(decoded)
      .map((item) {
        return QuizData(
          question: '',
          options: const [],
          answer: '',
          essayQuestion: _requiredString(item, 'question'),
          essayAnswer: _requiredString(item, 'answer'),
        );
      })
      .toList(growable: false);
}

List<QuizData> _decodeCombinedQuestions(
  Map<String, dynamic> decoded,
  int questionCount,
) {
  return _decodeQuestionList(decoded)
      .map((item) {
        return QuizData(
          question: _requiredString(item, 'question'),
          options: _requiredStringList(item, 'options'),
          answer: _requiredString(item, 'answer'),
          essayQuestion: _requiredString(item, 'essayQuestion'),
          essayAnswer: _requiredString(item, 'essayAnswer'),
        );
      })
      .toList(growable: false);
}

List<Map<dynamic, dynamic>> _decodeQuestionList(Map<String, dynamic> decoded) {
  final questions = decoded['questions'];
  if (questions is! List || questions.isEmpty) {
    throw const FormatException('OpenRouter did not return any questions.');
  }

  return questions
      .map((question) {
        if (question is! Map) {
          throw const FormatException('A quiz question was invalid.');
        }
        return question;
      })
      .toList(growable: false);
}

Map<String, dynamic> _decodeJson(String response) {
  final text = response.trim();
  final start = text.indexOf('{');
  final end = text.lastIndexOf('}');
  if (start < 0 || end <= start) {
    throw const FormatException('OpenRouter did not return a JSON object.');
  }

  final decoded = jsonDecode(text.substring(start, end + 1));
  if (decoded is! Map<String, dynamic>) {
    throw const FormatException('OpenRouter did not return a JSON object.');
  }
  return decoded;
}

String _requiredString(Map<dynamic, dynamic> data, String key) {
  final value = data[key];
  if (value is! String || value.trim().isEmpty) {
    throw FormatException('Missing or invalid "$key" in response.');
  }
  return value.trim();
}

List<String> _requiredStringList(Map<dynamic, dynamic> data, String key) {
  final value = data[key];
  if (value is! List || value.length != 4) {
    throw FormatException('Missing or invalid "$key" in response.');
  }
  return value
      .map((item) {
        if (item is! String || item.trim().isEmpty) {
          throw FormatException('Invalid item in "$key".');
        }
        return item.trim();
      })
      .toList(growable: false);
}
