import 'package:flutter/material.dart';
import 'package:project/component/neu_box.dart';
import 'package:project/pages/playlist_provider.dart';
import 'package:provider/provider.dart';

class SongPage extends StatelessWidget {
  const SongPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PlaylistProvider>(
      builder: (context, provider, child) {
        final playlist = provider.playlist;
        final currentSong = playlist[provider.currentSongIndex ?? 0];

        return Scaffold(
          backgroundColor: Colors.grey[300],
          body: Padding(
            padding: const EdgeInsets.only(left: 25, right: 25, bottom: 25),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                        onPressed: () {
                          provider.pauseSong();
                          Navigator.pop(context);
                        },
                        icon: Icon(Icons.arrow_back)
                    ),

                    Text("P L A Y L I S T"),

                    IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.menu)
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                NeuBox(
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(currentSong.albumArtImagePath, width: 350)
                      ),
                      Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  currentSong.songName,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                  ),
                                ),
                                Text(currentSong.artistName)
                              ],
                            ),

                            Icon(
                              Icons.favorite,
                              color: Colors.red,
                            )
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 25.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(provider.currentDuration.toString().split('.').first.substring(2)),
                                  GestureDetector(
                                    onTap: provider.toggleShuffle,
                                    child: Icon(provider.shuffleModeEnabled ? Icons.shuffle_on_outlined : Icons.shuffle),
                                  ),
                                  GestureDetector(
                                    onTap: provider.repeatSong,
                                    child: Icon(provider.repeatModeEnabled ? Icons.repeat_on : Icons.repeat),
                                  ),
                                  Text(provider.totalDuration.toString().split('.').first.substring(2)),
                                ],
                              ),
                            ),

                            SliderTheme(
                                data: SliderTheme.of(context).copyWith(
                                    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 0)
                                ),
                                child: Slider(
                                    activeColor: Colors.black,
                                    inactiveColor: Colors.grey,
                                    min: 0,
                                    max: provider.totalDuration.inSeconds.toDouble(),
                                    value: provider.currentDuration.inSeconds.toDouble(),
                                    onChanged: (value) {
                                      provider.seekTo(Duration(seconds: value.toInt()));
                                    }
                                )
                            )
                          ]
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: provider.playPreviousSong,
                              child: NeuBox(
                                  child: Icon(Icons.skip_previous)
                              ),
                            ),
                          ),

                          const SizedBox(width: 20),

                          Expanded(
                            flex: 2,
                            child: GestureDetector(
                              onTap: provider.pauseOrResumeSong,
                              child: NeuBox(
                                child: Icon(provider.isPlaying ? Icons.pause : Icons.play_arrow),
                              ),
                            ),
                          ),

                          const SizedBox(width: 20),

                          Expanded(
                            child: GestureDetector(
                              onTap: provider.playNextSong,
                              child: NeuBox(
                                  child: Icon(Icons.skip_next)
                              ),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }
    );
  }
}
