import 'package:flutter/material.dart';
import 'package:music_app/view/play_music/widgets/up_next_section_play_music_page.dart';
import 'package:music_app/view/play_music/widgets/up_next_song_songname_artistname_playing_music_page.dart';

import '../../../core/resources/colors_manager.dart';
import '../../../core/resources/height_manager.dart';
import '../../../core/resources/padding_manager.dart';
import '../../../core/resources/width_manager.dart';

class NextSongAllWidget extends StatelessWidget {
  const NextSongAllWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: HeightManager.h111,
      width: WidthManagers.w362,
      decoration: BoxDecoration(
        color: ColorsManager.lightPurple,
        borderRadius: BorderRadiusGeometry.circular(
          PaddingManager.p10,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(PaddingManager.p10),
        child: Column(
          children: [
            UpNextSectionPlayMusicPage(),
            SizedBox(height: HeightManager.h4),
            UpNextSongNameArtistNamePlayingMusicPage()

          ],
        ),
      ),
    );
  }
}
