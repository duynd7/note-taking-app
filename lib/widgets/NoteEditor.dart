import 'package:flutter/material.dart';

class NoteEditor extends StatelessWidget {
  final Function(String, String) onAddNoteCallback;
  final TextEditingController _noteTitleController = TextEditingController();
  final TextEditingController _noteContentController = TextEditingController();
  final String? title; // for editing
  final String? content; // for editing
  final bool isEditMode;

  NoteEditor({
    super.key,
    required this.onAddNoteCallback,
    required this.isEditMode,
    this.title,
    this.content,
  }) {
    if (title != null) {
      _noteTitleController.text = title!;
    }
    if (content != null) {
      _noteContentController.text = content!;
    }
  }

  void clearInputs() {
    _noteTitleController.clear();
    _noteContentController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: isEditMode ? Text("Edit Note") : Text("Add Note")),
      body: Container(
        padding: EdgeInsets.all(5),
        child: Column(
          spacing: 10,
          children: [
            TextField(
              controller: _noteTitleController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Title"),
              ),
            ),
            TextField(
              controller: _noteContentController,
              minLines: 20,
              maxLines: 100,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Content"),
              ),
            ),
            Row(
              spacing: 20,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  child: isEditMode ? Text("Save Note") : Text("Add Note"),
                  onPressed: () {
                    onAddNoteCallback.call(
                      _noteTitleController.text,
                      _noteContentController.text,
                    );
                    Navigator.pop(context);
                  },
                ),
                TextButton(
                  onPressed: clearInputs,
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.red
                  ),
                  child: const Text(
                    "Clear",
                    style: TextStyle(color: Colors.redAccent),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
