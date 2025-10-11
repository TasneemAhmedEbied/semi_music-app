import 'package:flutter/material.dart';
import 'package:music_app/controller/now_playing_controller.dart';
import 'package:music_app/core/resources/assets_values_manager.dart';
import 'package:music_app/core/resources/font_manager.dart';
import 'package:music_app/core/resources/height_manager.dart';
import 'package:music_app/core/resources/padding_manager.dart';
import 'package:music_app/core/resources/radius_values_manager.dart';
import 'package:music_app/core/resources/width_manager.dart';

import '../../../controller/home_controller.dart';
import '../../../core/resources/colors_manager.dart';
import '../../../core/resources/routes_manager.dart';
import '../../../core/resources/string_values.dart';
import '../widgets/controllers_of_now_playing_page.dart';
import '../widgets/music_controller_song_play_musicpage.dart';
import '../widgets/next_song_all_widget.dart';
import '../widgets/now_playing_section_play_music.dart';
import '../widgets/shadow_of_songs_playing_music_page.dart';
import '../widgets/slider_section_now_playing_page.dart';
import '../widgets/up_next_section_play_music_page.dart';
import '../widgets/up_next_song_songname_artistname_playing_music_page.dart';

class PlayMusic extends StatefulWidget {
  const PlayMusic({super.key});
  @override
  State<PlayMusic> createState() => _PlayMusicState();
}

class _PlayMusicState extends State<PlayMusic> {
  late NowPlayingController _controller;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
_controller = NowPlayingController(context: context,);
  }
  @override
  Widget build(BuildContext context) {
    _controller.getIndexArguments();

    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: ColorsManager.bottomNavigator,
        selectedItemColor: ColorsManager.bottomNavigatorIcon,
        unselectedItemColor: Colors.white,
        showUnselectedLabels: false,
        showSelectedLabels: false,

        items: [
          for (int i = 0; i < HomeController.homeIcon.length; i++)
            BottomNavigationBarItem(
              icon: HomeController.homeIcon[i],
              label: "",
            ),
        ],
      ),

      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: ColorsManager.screenBackgroundGradient,
          ),
        ),
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(
            horizontal: PaddingManager.p15,
            vertical: PaddingManager.p51,
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                NowPlayingSectionPlayMusicpage(),
                Padding(
                  padding: EdgeInsetsGeometry.only(
                    top: 98,
                    left: 76,
                    right: 76,
                    bottom: 23,
                  ),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(
                          RadiusValuesManager.r35,
                        ),
                        child: Image.asset(
                          _controller.recentlyPlayedModel.image,
                          height: HeightManager.h230,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      ShadowOfSongPlayingMusicPage(),
                    ],
                  ),
                ),

                Text(
                  _controller.recentlyPlayedModel.songName,
                  style: TextStyle(
                    color: ColorsManager.white,
                    fontSize: FontSizeManagers.f25,
                    fontFamily: FontsManagers.orbitronName,
                  ),
                ),
                SizedBox(height: HeightManager.h4),
                Text(
                  //* complete
                _controller.recentlyPlayedModel.artistName,
                  style: TextStyle(
                    color: ColorsManager.lightPurple,
                    fontSize: FontSizeManagers.f18,
                    fontFamily: FontsManagers.orbitronName,

                  ),
                ),
                SizedBox(height: HeightManager.h30),
                MusicControlSongPlayMusicpage(),
                //Todo control the position and the control it to the time
                SliderSectionNowPlayingPage(),
                //Todo make time of the song and connect it to slider
                SizedBox(height: HeightManager.h20),
                ControlsOfNowPlayingPage(),
                SizedBox(height: HeightManager.h30),
                NextSongAllWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}




