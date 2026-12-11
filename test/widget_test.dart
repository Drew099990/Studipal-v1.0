import 'package:flutter_test/flutter_test.dart';
import 'package:studipal/screens/talktodocuments/document_context.dart';

void main() {
  test('document context normalizes whitespace', () {
    expect(
      limitDocumentContext('  First line\n\n Second line  '),
      'First line Second line',
    );
  });

  test('document context truncates long input', () {
    final text = limitDocumentContext('a' * 20, maxCharacters: 10);

    expect(text, '${'a' * 10}\n[Document truncated]');
  });
}
