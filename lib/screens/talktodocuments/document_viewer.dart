import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:office_viewer/office_viewer.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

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
  final _officeController = OfficeDocumentController();

  late Future<Uint8List> _fileBytes;
  late Future<void> _officeDocument;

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

  @override
  void dispose() {
    _officeController.dispose();
    super.dispose();
  }

  void _setFile(PlatformFile file) {
    _fileBytes = file.readAsBytes();
    _officeDocument = file.extension?.toLowerCase() == 'docx'
        ? _loadOfficeDocument(file)
        : Future.value();
  }

  Future<void> _loadOfficeDocument(PlatformFile file) async {
    final bytes = await file.readAsBytes();
    if (!mounted || !identical(file, widget.file)) {
      return;
    }
    await _officeController.load(
      DocumentSource.bytes(bytes, fileName: file.name),
    );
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
      return FutureBuilder<void>(
        future: _officeDocument,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return _error('This Word document could not be displayed.');
          }

          final foregroundColor = widget.darkMode
              ? Colors.white70
              : Colors.black87;
          final backgroundColor = widget.darkMode
              ? const Color.fromARGB(146, 6, 25, 61)
              : Colors.white;

          return OfficeDocumentView(
            controller: _officeController,
            backgroundColor: backgroundColor,
            loadingBuilder: (_) => ColoredBox(
              color: backgroundColor,
              child: Center(
                child: CircularProgressIndicator(color: foregroundColor),
              ),
            ),
            errorBuilder: (context, error, retry) => ColoredBox(
              color: backgroundColor,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 12),
                      Text(
                        error.message,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: foregroundColor),
                      ),
                      const SizedBox(height: 40),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: widget.darkMode
                              ? Colors.white70
                              : const Color.fromARGB(38, 24, 86, 168),
                          foregroundColor: const Color.fromARGB(
                            215,
                            15,
                            46,
                            90,
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 7,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: retry,
                        icon: const Icon(Icons.refresh),
                        label: const Text(
                          'Try again',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(137, 22, 58, 112),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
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
