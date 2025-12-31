import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../models/song.dart';
import '../services/music_service.dart';
import '../widgets/dialogs/upload_song_dialog.dart';
import 'player_screen.dart';

class MusicScreen extends StatefulWidget {
  final bool isPro;
  final VoidCallback onUpgradeTap;

  MusicScreen({required this.isPro, required this.onUpgradeTap});

  @override
  _MusicScreenState createState() => _MusicScreenState();
}

class _MusicScreenState extends State<MusicScreen> {
  // Use a static player to persist playback across tab switches if revisited,
  // but strictly speaking for this refactor we instance it here.
  // Ideally, this should be in a global provider.
  final AudioPlayer _audioPlayer = AudioPlayer(); 
  final MusicService _musicService = MusicService();
  
  List<Song> songs = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSongs();
  }
  
  Future<void> _loadSongs() async {
    final fetchedSongs = await _musicService.getSongs();
    if (mounted) {
      setState(() {
        songs = fetchedSongs;
        _isLoading = false;
      });
    }
  }

  void _openPlayer(int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (context) => PlayerScreen(
          songs: songs, 
          initialIndex: index,
          audioPlayer: _audioPlayer,
        ),
      ),
    );
  }

  @override
  void dispose() {
    // If we want playback to stop when leaving the music tab (unlikely for a real app but safer for now)
    // _audioPlayer.dispose(); 
    // Commented out: keep instance for passed player screen. 
    // Actually, if MusicScreen creates PlayerScreen and passes _audioPlayer, 
    // disposing _audioPlayer when MusicScreen disposes (e.g. tab switch destruction) might break things.
    // Ideally AudioPlayer should be lifted up. 
    // But for this task, the MusicScreen is kept alive or rebuilt.
    // We'll dispose it.
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Ad Banner for Free Users
        if (!widget.isPro)
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16),
            color: Colors.amber.shade700,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    '🎵 Remove ads with Pro',
                    style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                  ),
                ),
                ElevatedButton(
                  onPressed: widget.onUpgradeTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.amber,
                  ),
                  child: Text('Upgrade'),
                ),
              ],
            ),
          ),

        // Upload Button
        Padding(
          padding: EdgeInsets.all(16),
          child: ElevatedButton.icon(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => UploadSongDialog(
                  onUpload: (title, artist) {
                    // Logic to upload would go here
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Upload feature coming soon!')),
                    );
                  },
                ),
              );
            },
            icon: Icon(Icons.upload),
            label: Text('Upload Song'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ),

        // Song List
        Expanded(
          child: _isLoading 
            ? Center(child: CircularProgressIndicator(color: Colors.purple))
            : ListView.builder(
                itemCount: songs.length,
                itemBuilder: (context, index) {
                  final song = songs[index];
                  return Card(
                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    color: Color(0xFF16213e), // Standard card color
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(song.coverUrl),
                        backgroundColor: Colors.purple,
                        onBackgroundImageError: (_, __) => Icon(Icons.music_note),
                      ),
                      title: Text(
                        song.title,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(song.artist),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(song.duration, style: TextStyle(color: Colors.grey)),
                          SizedBox(width: 8),
                          Icon(Icons.play_circle_outline, color: Colors.purple, size: 32),
                        ],
                      ),
                      onTap: () => _openPlayer(index),
                    ),
                  );
                },
              ),
        ),
      ],
    );
  }
}
