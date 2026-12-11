import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:file_picker/file_picker.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:xml/xml.dart';

Future<String> extractDocumentText(PlatformFile file) async {
  final bytes = await file.readAsBytes();
  final extension = file.extension?.toLowerCase();

  if (extension == 'pdf') {
    final document = PdfDocument(inputBytes: bytes);
    try {
      return PdfTextExtractor(document).extractText();
    } finally {
      document.dispose();
    }
  }

  if (extension == 'docx') {
    final archive = ZipDecoder().decodeBytes(bytes);
    final documentFile = archive.files.firstWhere(
      (entry) => entry.name == 'word/document.xml',
      orElse: () =>
          throw const FormatException('The DOCX document XML is missing.'),
    );
    final document = XmlDocument.parse(
      utf8.decode(documentFile.content as List<int>),
    );

    return document.descendants
        .where(
          (node) =>
              node is XmlElement &&
              node.name.local == 'p' &&
              node.name.prefix == 'w',
        )
        .map((paragraph) {
          final text = StringBuffer();
          for (final node in paragraph.descendants.whereType<XmlElement>()) {
            if (node.name.prefix != 'w') {
              continue;
            }

            switch (node.name.local) {
              case 't':
                text.write(node.innerText);
              case 'tab':
                text.write('\t');
              case 'br':
              case 'cr':
                text.writeln();
            }
          }
          return text.toString();
        })
        .where((text) => text.trim().isNotEmpty)
        .join('\n');
  }

  throw UnsupportedError('Only PDF and DOCX documents are supported.');
}

String limitDocumentContext(String text, {int maxCharacters = 50000}) {
  final normalized = text.replaceAll(RegExp(r'\s+'), ' ').trim();
  if (normalized.length <= maxCharacters) {
    return normalized;
  }
  return '${normalized.substring(0, maxCharacters)}\n[Document truncated]';
}
