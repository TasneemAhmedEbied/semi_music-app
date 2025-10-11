import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:music_app/core/resources/string_values.dart';
import 'package:music_app/model/recently_played_model.dart';
import 'package:music_app/view/play_music/screen/play_music.dart';

class NowPlayingController {
  final BuildContext context;
  late RecentlyPlayedModel recentlyPlayedModel;

  NowPlayingController({required this.context});

  void getIndexArguments() {
    var args = ModalRoute.of(context)!.settings.arguments;
    if (args is int) {
      recentlyPlayedModel = Utils.listRecentlyPlayed[args];
   // play Music
      PlayMusic();
    }
  }
  void playMusic() {
    final AudioPlayer player = AudioPlayer();
    final AudioCache cache = AudioCache();
    cache.load(recentlyPlayedModel.pathSong);
  }
}
