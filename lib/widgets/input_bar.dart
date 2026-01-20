import 'package:flutter/material.dart';

class InputBar  extends StatefulWidget {
  final Function(String) onSendMessage;
  const InputBar({Key? key, required this.onSendMessage}) : super(key : key);

  @override
 State<InputBar> createState() => _inputBarState();

}

class _inputBarState extends State<InputBar> {
  final TextEditingController _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _textController.text.trim();
    if (text.isNotEmpty) {
      widget.onSendMessage(text);
      _textController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(50),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _textController,
              decoration: InputDecoration(
                hintText: 'How Can I help you?',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50)),
                contentPadding: EdgeInsets.symmetric(
                    horizontal: 8, vertical: 16),
              ),
              onSubmitted: (value) => _sendMessage(),
            ),
          ),
          SizedBox(width: 20),
          FloatingActionButton(
            onPressed: _sendMessage,
            mini: true,
            backgroundColor: Colors.black,
            child: Icon(Icons.send_time_extension_sharp),
          ),
        ],
      ),
    );
  }
}