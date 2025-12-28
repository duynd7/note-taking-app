import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Note {
  String title;
  String content;
  DateTime lastUpdate; // Không nên để null nếu bạn luôn khởi tạo nó

  Note({
    required this.title, 
    required this.content, 
    DateTime? lastUpdate
  }) : lastUpdate = lastUpdate ?? DateTime.now();
}

class NoteItem extends StatelessWidget {
  final VoidCallback onClickCallback;
  final VoidCallback onLongPressCallback;
  final Note note;

  const NoteItem({
    super.key,
    required this.note,
    required this.onClickCallback,
    required this.onLongPressCallback,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: Colors.grey[100],
      elevation: 0,
      child: InkWell(
        onTap: onClickCallback,
        onLongPress: onLongPressCallback,
        borderRadius: BorderRadius.circular(15),
        hoverColor: Colors.grey[300],
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title Row
              Row(
                children: [
                  Expanded(
                    child: Text(
                      note.title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8), // For spacing
              // Content
              Text(
                note.content,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 14, color: Colors.black87),
              ),
              const SizedBox(height: 12),
              // Footer
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'Last updated: ${DateFormat('dd/MM/yyyy HH:mm').format(note.lastUpdate.toLocal())}',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}