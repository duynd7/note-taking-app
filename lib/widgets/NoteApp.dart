import 'package:flutter/material.dart';
import 'package:note_taking_app/widgets/NoteEditor.dart';
import 'package:note_taking_app/widgets/NoteItem.dart';

class NoteApp extends StatefulWidget {
  const NoteApp({super.key});

  @override
  State<NoteApp> createState() => _NoteAppState();
}

class _NoteAppState extends State<NoteApp> {
  List<Note> notes = [];
  Note? currentEdittingNote;

  void addNote(String title, String content) {
    setState(() {
      notes.add(Note(title: title.trim(), content: content));
    });
    currentEdittingNote = null;
  }

  void editNote(String title, String content) {
    setState(() {
      if (currentEdittingNote != null) {
        int noteIndex = notes.indexOf(currentEdittingNote!);
        if (noteIndex >= 0) {
          Note note = notes[noteIndex];
          note.title = title;
          note.content = content;
          note.lastUpdate = DateTime.now();
        }
      }
    });
    currentEdittingNote = null;
  }

  void openNoteEditor(Note? edittingNote) {
    if (edittingNote != null) {
      currentEdittingNote = edittingNote;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => NoteEditor(
          onAddNoteCallback: edittingNote == null ? addNote : editNote,
          isEditMode: edittingNote != null,
          title: edittingNote?.title,
          content: edittingNote?.content,
        ),
      ),
    );
  }

  void deleteCurrentNote() {
    setState(() {
      if (currentEdittingNote != null) {
        int noteIndex = notes.indexOf(currentEdittingNote!);
        if (noteIndex >= 0) {
          notes.removeAt(noteIndex);
        }
      }
    });
    currentEdittingNote = null;
  }

  void showDeleteDialog(BuildContext context, Note deletingNote) {
    currentEdittingNote = deletingNote;
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SizedBox(
          height: 200,
          child: Center(
            child: Column(
              spacing: 20,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                RichText(
                  text: TextSpan(
                    text: "Delete ",
                    style: TextStyle(color: Colors.red),
                    children: [
                      TextSpan(
                        text: deletingNote.title,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: " permernantly?"),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 20,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      child: Text('Delete'),
                      onPressed: () {
                        deleteCurrentNote();
                        Navigator.pop(context);
                      },
                    ),
                    ElevatedButton(
                      child: Text('Cancel'),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              onPressed: () => openNoteEditor(null),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 5,
                children: [const Icon(Icons.add), const Text("New Note")],
              ),
            ),
          ),
          Container(height: 30),
          Container(
            child: Expanded(
              child: notes.isEmpty
                  ? Text("Click the button above to add note!")
                  : ListView.builder(
                      itemCount: notes.length,
                      itemBuilder: (context, index) {
                        return NoteItem(
                          note: notes[index],
                          onClickCallback: () => openNoteEditor(notes[index]),
                          onLongPressCallback: () =>
                              showDeleteDialog(context, notes[index]),
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
