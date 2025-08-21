import 'package:flutter/material.dart';
import 'package:project/pages/playlist_provider.dart';
import 'package:project/pages/song_page.dart';
import 'package:provider/provider.dart';
import '../model/song.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late final dynamic playlistProvider;

  @override
  void initState() {
    super.initState();
    playlistProvider = Provider.of<PlaylistProvider>(context, listen: false);
    playlistProvider.currentSongIndex = 0;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( backgroundColor: Colors.grey[300],elevation: 50, title: const Text("P L A Y L I S T")),
      body: Consumer<PlaylistProvider>(
        builder: (context, provider, child) {
          final List<Song> playlist = provider.playlist;
          return ListView.builder(
            itemCount: playlist.length,
              itemBuilder: (context, index) {
              final Song song = playlist[index];
                return ListTile(
                  title: Text(song.songName),
                  subtitle: Text(song.artistName),
                  leading: Image.asset(song.albumArtImagePath),
                  onTap: () => goToSong(index),
                );
              }
          );
        },
      ),
    );
  }
  void goToSong(int index) {
    playlistProvider.currentSongIndex = index;
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => const SongPage()
        )
    );
  }
}
