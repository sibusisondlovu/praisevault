import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/song.dart';

class MusicService {
  String get baseUrl {
    if (Platform.isAndroid) {
      return 'http://10.0.2.2:3000/api';
    }
    return 'http://localhost:3000/api';
  }

  Future<List<Song>> getSongs() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/songs'));

      if (response.statusCode == 200) {
        List<dynamic> body = json.decode(response.body);
        List<Song> songs = body.map((dynamic item) => Song.fromJson(item)).toList();
        return songs;
      } else {
        throw Exception('Failed to load songs: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching songs: $e');
      // Fallback to empty list or handle error appropriately. 
      // In a real app we might throw specific exceptions.
      return [];
    }
  }
}
