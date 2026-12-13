import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:studipal/screens/talktodocuments/document_context.dart';

void main() {
  test('DOCX text can be extracted for preview and document chat', () async {
    const documentXml = '''
<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main">
  <w:body>
    <w:p><w:r><w:t>First paragraph</w:t></w:r></w:p>
    <w:p><w:r><w:t>Second</w:t></w:r><w:tab/><w:r><w:t>paragraph</w:t></w:r></w:p>
  </w:body>
</w:document>
''';
    final documentBytes = utf8.encode(documentXml);
    final archive = Archive()
      ..addFile(
        ArchiveFile('word/document.xml', documentBytes.length, documentBytes),
      );
    final fileBytes = ZipEncoder().encode(archive);
    final file = _MemoryPlatformFile(
      'notes.docx',
      Uint8List.fromList(fileBytes),
    );

    expect(
      await extractDocumentText(file),
      'First paragraph\nSecond\tparagraph',
    );
  });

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

final class _MemoryPlatformFile extends PlatformFile {
  _MemoryPlatformFile(this.name, this._bytes);

  @override
  final String name;

  final Uint8List _bytes;

  @override
  Uri get uri => Uri.dataFromBytes(_bytes);

  @override
  Never get xFile => throw UnimplementedError();

  @override
  int lengthSync() => _bytes.length;

  @override
  Future<int> length() async => _bytes.length;

  @override
  Future<Uint8List> readAsBytes() async => _bytes;

  @override
  Stream<Uint8List> readAsByteStream() => Stream.value(_bytes);
}
