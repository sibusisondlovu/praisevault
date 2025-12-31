import 'package:flutter/material.dart';

class UploadSongDialog extends StatefulWidget {
  final Function(String, String) onUpload;

  UploadSongDialog({required this.onUpload});

  @override
  _UploadSongDialogState createState() => _UploadSongDialogState();
}

class _UploadSongDialogState extends State<UploadSongDialog> {
  final _titleController = TextEditingController();
  final _artistController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Upload Song'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _titleController,
            decoration: InputDecoration(
              labelText: 'Song Title',
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 16),
          TextField(
            controller: _artistController,
            decoration: InputDecoration(
              labelText: 'Artist Name',
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              // File picker would go here
            },
            icon: Icon(Icons.upload_file),
            label: Text('Choose Audio File'),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_titleController.text.isNotEmpty && _artistController.text.isNotEmpty) {
              widget.onUpload(_titleController.text, _artistController.text);
              Navigator.pop(context);
            }
          },
          child: Text('Upload'),
        ),
      ],
    );
  }
}
