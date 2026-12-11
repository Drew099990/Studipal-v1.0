import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

const _endpoint = 'https://openrouter.ai/api/v1/chat/completions';
const _model = 'openai/gpt-4o-mini';
const _configAsset = 'openrouter.env.json';

Future<String>? _apiKeyFuture;

Future<String> getOpenRouterResponse({
  required String userMessage,
  required String documentText,
  required List<Map<String, String>> history,
}) {
  return _sendRequest([
    {
      'role': 'system',
      'content':
          'Answer questions about the supplied document. Use only the '
          'document context and the conversation history. If the answer is '
          'not in the document, say so clearly.\n\nDocument:\n$documentText',
    },
    ...history,
    {'role': 'user', 'content': userMessage},
  ]);
}

Future<String> getDocumentTaskResponse({
  required String documentText,
  required String taskInstructions,
}) {
  return _sendRequest([
    {
      'role': 'system',
      'content':
          'Complete the task using only the supplied document. '
          'Return valid JSON with no markdown fencing.',
    },
    {
      'role': 'user',
      'content': '$taskInstructions\n\nDocument:\n$documentText',
    },
  ], temperature: 0.1);
}

Future<String> _sendRequest(
  List<Map<String, String>> messages, {
  double temperature = 0.2,
}) async {
  final apiKey = await (_apiKeyFuture ??= _loadApiKey());

  final response = await http.post(
    Uri.parse(_endpoint),
    headers: {
      'Authorization': 'Bearer $apiKey',
      'Content-Type': 'application/json',
    },
    body: jsonEncode({
      'model': _model,
      'messages': messages,
      'temperature': temperature,
    }),
  );

  if (response.statusCode < 200 || response.statusCode >= 300) {
    throw Exception(
      'OpenRouter request failed with status ${response.statusCode}.',
    );
  }

  final decoded = jsonDecode(response.body);
  if (decoded is! Map<String, dynamic>) {
    throw const FormatException('OpenRouter returned an invalid response.');
  }

  final choices = decoded['choices'];
  if (choices is! List || choices.isEmpty || choices.first is! Map) {
    throw const FormatException('OpenRouter returned no response choices.');
  }

  final message = (choices.first as Map)['message'];
  if (message is! Map) {
    throw const FormatException('OpenRouter returned an invalid message.');
  }

  final content = message['content'];
  if (content is! String || content.trim().isEmpty) {
    throw const FormatException('OpenRouter returned an empty response.');
  }
  return content.trim();
}

Future<String> _loadApiKey() async {
  final config = jsonDecode(await rootBundle.loadString(_configAsset));
  if (config is! Map<String, dynamic>) {
    throw const FormatException('OpenRouter configuration is invalid.');
  }

  final apiKey = config['OPENROUTER_API_KEY'];
  if (apiKey is! String || apiKey.trim().isEmpty) {
    throw const FormatException(
      'OPENROUTER_API_KEY is missing from openrouter.env.json.',
    );
  }
  return apiKey.trim();
}
