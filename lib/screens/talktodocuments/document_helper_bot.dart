import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:studipal/screens/ai/chat.dart';
import 'package:studipal/screens/talktodocuments/document_context.dart';

class DocumentHelperBot extends StatefulWidget {
  const DocumentHelperBot({
    super.key,
    required this.file,
    required this.darkMode,
  });

  final PlatformFile? file;
  final bool darkMode;

  @override
  State<DocumentHelperBot> createState() => _DocumentHelperBotState();
}

class _DocumentHelperBotState extends State<DocumentHelperBot> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();
  final _messages = <_ChatMessage>[
    const _ChatMessage(
      text: 'Ask me anything about your uploaded document.',
      isUser: false,
    ),
  ];
  bool _isLoading = false;

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _sendMessage() async {
    final text = _controller.text.trim();
    final file = widget.file;
    if (text.isEmpty || file == null || _isLoading) {
      return;
    }

    setState(() {
      _messages.add(_ChatMessage(text: text, isUser: true));
      _isLoading = true;
      _controller.clear();
    });
    _scrollToBottom();

    try {
      final documentText = limitDocumentContext(
        await extractDocumentText(file),
      );
      if (documentText.isEmpty) {
        throw StateError('The selected document has no readable text.');
      }

      final history = _messages
          .sublist(1, _messages.length - 1)
          .map(
            (message) => {
              'role': message.isUser ? 'user' : 'assistant',
              'content': message.text,
            },
          )
          .toList();

      final response = await getOpenRouterResponse(
        userMessage: text,
        documentText: documentText,
        history: history,
      );

      if (!mounted) {
        return;
      }
      setState(() {
        _messages.add(_ChatMessage(text: response, isUser: false));
      });
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _messages.add(
          _ChatMessage(
            text: 'Unable to answer: $error',
            isUser: false,
            isError: true,
          ),
        );
      });
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
        _scrollToBottom();
      }
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) {
        return;
      }
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final textColor = widget.darkMode ? Colors.white70 : Colors.black87;
    final backgroundColor = widget.darkMode
        ? const Color.fromARGB(255, 5, 10, 27)
        : Colors.white;

    return Container(
      height: MediaQuery.sizeOf(context).height * 0.75,
      color: backgroundColor,
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        children: [
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.smart_toy_outlined,
                color: widget.darkMode ? Colors.white70 : Colors.black54,
              ),
              SizedBox(width: 6),
              Text(
                'Helper Bot',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: widget.darkMode
                      ? Colors.white70
                      : const Color.fromARGB(136, 33, 72, 156),
                ),
              ),
            ],
          ),
          const Divider(thickness: 2),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(12),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return Align(
                  alignment: message.isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.sizeOf(context).width * 0.82,
                    ),
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: message.isError
                          ? Colors.red.withValues(alpha: 0.12)
                          : message.isUser
                          ? Colors.blue.withValues(alpha: 0.16)
                          : (widget.darkMode
                                ? Colors.white10
                                : Colors.black.withValues(alpha: 0.05)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      message.text,
                      style: TextStyle(color: textColor),
                    ),
                  ),
                );
              },
            ),
          ),
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.only(bottom: 8),
              child: SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.blueAccent,
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 22),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    enabled: widget.file != null && !_isLoading,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _sendMessage(),
                    decoration: InputDecoration(
                      hintText: widget.file == null
                          ? 'Upload a document first'
                          : 'Ask about your document...',
                      border: const OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                widget.file != null
                    ? IconButton(
                        onPressed: widget.file == null || _isLoading
                            ? null
                            : _sendMessage,
                        icon: const Icon(Icons.send),
                        color: Colors.blue,
                      )
                    : SizedBox(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatMessage {
  const _ChatMessage({
    required this.text,
    required this.isUser,
    this.isError = false,
  });

  final String text;
  final bool isUser;
  final bool isError;
}
