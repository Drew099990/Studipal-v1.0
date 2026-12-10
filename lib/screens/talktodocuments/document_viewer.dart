import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:xml/xml.dart';

class DocumentViewer extends StatefulWidget {
  const DocumentViewer({
    super.key,
    required this.file,
    required this.darkMode,
    required this.onSelectAnother,
  });

  final PlatformFile file;
  final bool darkMode;
  final VoidCallback onSelectAnother;

  @override
  State<DocumentViewer> createState() => _DocumentViewerState();
}

class _DocumentViewerState extends State<DocumentViewer> {
  late Future<Uint8List> _fileBytes;
  late Future<String> _wordText;

  @override
  void initState() {
    super.initState();
    _setFile(widget.file);
  }

  @override
  void didUpdateWidget(covariant DocumentViewer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.file != widget.file) {
      _setFile(widget.file);
    }
  }

  void _setFile(PlatformFile file) {
    _fileBytes = file.readAsBytes();
    _wordText = file.extension?.toLowerCase() == 'docx'
        ? _fileBytes.then(_readWordDocument)
        : Future.value('');
  }

  Future<String> _readWordDocument(Uint8List bytes) async {
    final archive = ZipDecoder().decodeBytes(bytes);
    final documentFile = archive.files.where(
      (file) => file.name == 'word/document.xml',
    );

    if (documentFile.isEmpty) {
      throw const FormatException('The DOCX document XML is missing.');
    }

    final document = XmlDocument.parse(
      utf8.decode(documentFile.single.content as List<int>),
    );
    final paragraphs = document.descendants.where(
      (node) =>
          node is XmlElement &&
          node.name.local == 'p' &&
          node.name.prefix == 'w',
    );

    return paragraphs
        .map((paragraph) {
          final text = StringBuffer();
          for (final node in paragraph.descendants) {
            if (node is! XmlElement) {
              continue;
            }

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
        .where((text) => text.isNotEmpty)
        .join('\n');
  }

  @override
  Widget build(BuildContext context) {
    final extension = widget.file.extension?.toLowerCase();

    return Column(
      children: [
        Divider(height: 1, color: Colors.black12),

        Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 0),
          child: Row(
            children: [
              Divider(height: 1, color: Colors.black12),
              Expanded(
                child: Text(
                  widget.file.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: widget.darkMode ? Colors.white70 : Colors.black45,
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: widget.onSelectAnother,
                icon: Icon(
                  Icons.folder_open_outlined,
                  color: widget.darkMode ? Colors.white70 : Colors.black54,
                ),
                label: Text(
                  'Change',
                  style: TextStyle(
                    color: widget.darkMode ? Colors.white70 : Colors.black54,
                  ),
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(child: _buildDocument(extension)),
      ],
    );
  }

  Widget _buildDocument(String? extension) {
    if (extension == 'pdf') {
      return FutureBuilder<Uint8List>(
        future: _fileBytes,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError || snapshot.data == null) {
            return _error('The selected PDF could not be read.');
          }

          return SfPdfViewer.memory(snapshot.data!);
        },
      );
    }

    if (extension == 'docx') {
      return FutureBuilder<String>(
        future: _wordText,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return _error('This Word document could not be displayed.');
          }

          final text = snapshot.data?.trim();
          if (text == null || text.isEmpty) {
            return _error('This Word document has no readable text.');
          }

          return SelectionArea(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(
                  text,
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.5,
                    color: widget.darkMode ? Colors.white70 : Colors.black87,
                  ),
                ),
              ],
            ),
          );
        },
      );
    }

    return _error(
      'Legacy .doc files cannot be displayed in the app. '
      'Please select a PDF or DOCX file.',
    );
  }

  Widget _error(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: widget.darkMode ? Colors.white70 : Colors.black54,
          ),
        ),
      ),
    );
  }
}
