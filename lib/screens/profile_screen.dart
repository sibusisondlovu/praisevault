import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final bool isPro;

  ProfileScreen({required this.isPro});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile'),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          CircleAvatar(
            radius: 50,
            backgroundColor: Colors.purple,
            child: Icon(Icons.person, size: 60, color: Colors.white),
          ),
          SizedBox(height: 16),
          Text(
            'Worship User',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'user@example.com',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
          SizedBox(height: 24),
          if (isPro)
            Card(
              color: Colors.amber.shade700,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.star, color: Colors.black),
                    SizedBox(width: 8),
                    Text(
                      'PRO Member',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          SizedBox(height: 16),
          ListTile(
            leading: Icon(Icons.library_music, color: Colors.purple),
            title: Text('My Playlists'),
            trailing: Icon(Icons.chevron_right),
            tileColor: Color(0xFF16213e),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          SizedBox(height: 8),
          ListTile(
            leading: Icon(Icons.download, color: Colors.purple),
            title: Text('Downloaded Songs'),
            trailing: Icon(Icons.chevron_right),
            tileColor: Color(0xFF16213e),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          SizedBox(height: 8),
          ListTile(
            leading: Icon(Icons.settings, color: Colors.purple),
            title: Text('Settings'),
            trailing: Icon(Icons.chevron_right),
            tileColor: Color(0xFF16213e),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          SizedBox(height: 8),
          ListTile(
            leading: Icon(Icons.info, color: Colors.purple),
            title: Text('About'),
            trailing: Icon(Icons.chevron_right),
            tileColor: Color(0xFF16213e),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ],
      ),
    );
  }
}
