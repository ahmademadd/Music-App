import 'dart:math';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:project/model/song.dart';

class PlaylistProvider extends ChangeNotifier {
  final List<Song> _playlist = [
    //Song1
    Song(
      songName: 'Baba',
      artistName: 'Amr Diab',
      albumArtImagePath: "assets/image/image1.png",
      audioPath: 'audio/audio1.mp3',
    ),

    //Song2
    Song(
    songName: 'Seket EL Kalam',
    artistName: 'Georges Wassouf',
    albumArtImagePath: "assets/image/image2.png",
    audioPath: 'audio/audio2.mp3',
    ),

    //Song3
    Song(
    songName: 'Kifek 3a fra2e',
    artistName: 'Fadel Chaker',
    albumArtImagePath: "assets/image/image3.png",
    audioPath: 'audio/audio3.mp3',
    ),
  ];

  int? _currentSongIndex;
  final AudioPlayer _audioPlayer = AudioPlayer();
  Duration _currentDuration = Duration.zero;
  Duration _totalDuration = Duration.zero;
  PlaylistProvider(){listenToDuration();}
  bool _isPlaying = false;
  bool _shuffleModeEnabled = false;
  bool _repeatModeEnabled = false;

  void playSong() async {
    final song = _playlist[currentSongIndex!].audioPath;
    await _audioPlayer.stop();
    await _audioPlayer.play(AssetSource(song));
    _isPlaying = true;
    notifyListeners();
  }
  void pauseSong() async {
    await _audioPlayer.pause();
    _isPlaying = false;
    notifyListeners();
  }
  void resumeSong() async {
    await _audioPlayer.resume();
    _isPlaying = true;
    notifyListeners();
  }
  void pauseOrResumeSong() {
    if (_isPlaying) {
      pauseSong();
    } else {
      resumeSong();
    }
    notifyListeners();
  }
  void seekTo(Duration duration) async {
    await _audioPlayer.seek(duration);
    notifyListeners();
  }
  void playNextSong() {
    if (_currentSongIndex != null && _currentSongIndex! < _playlist.length - 1) {
      _currentSongIndex = _currentSongIndex! + 1;
      playSong();
    } else if (shuffleModeEnabled) {
      playRandomSong();
    }
    else {
      _currentSongIndex = 0;
      playSong();
    }
  }
  void playPreviousSong() async {
    if (_currentDuration > Duration(seconds: 2)) {
      await _audioPlayer.seek(Duration.zero);
    } else if (_currentSongIndex != null && _currentSongIndex! > 0) {
      _currentSongIndex = _currentSongIndex! - 1;
      playSong();
    } else {
      _currentSongIndex = _playlist.length - 1;
      playSong();
    }
  }
  void listenToDuration() {
    _audioPlayer.onDurationChanged.listen((newDuration) {
      _totalDuration = newDuration;
      notifyListeners();
    });
    _audioPlayer.onPositionChanged.listen((newPosition) {
      _currentDuration = newPosition;
      notifyListeners();
    });
    _audioPlayer.onPlayerComplete.listen((event) {
      if (_shuffleModeEnabled) {
        playRandomSong();
      } else {
        playNextSong();
      }
    });
  }
  void repeatSong() {
    if (_repeatModeEnabled) {
      _repeatModeEnabled = false;
      _audioPlayer.setReleaseMode(ReleaseMode.release);
    } else {
      _repeatModeEnabled = true;
      _audioPlayer.setReleaseMode(ReleaseMode.loop);
    }
  }
  void playRandomSong() {
    int nextIndex;
    do {
      nextIndex = Random().nextInt(playlist.length);
    } while (nextIndex == currentSongIndex && playlist.length > 1);

    currentSongIndex = nextIndex;
    playSong();
  }

  void toggleShuffle() {
    _shuffleModeEnabled = !_shuffleModeEnabled;
  }

  List<Song> get playlist => _playlist;
  int? get currentSongIndex => _currentSongIndex;
  bool get isPlaying => _isPlaying;
  Duration get currentDuration => _currentDuration;
  Duration get totalDuration => _totalDuration;
  bool get shuffleModeEnabled => _shuffleModeEnabled;
  bool get repeatModeEnabled => _repeatModeEnabled;

  set currentSongIndex(int? index) {
    _currentSongIndex = index;
    if (_currentSongIndex != null) {
      playSong();
    }
    notifyListeners();

  }
}