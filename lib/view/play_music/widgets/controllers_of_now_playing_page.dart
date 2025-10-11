import 'package:flutter/material.dart';

import '../../../core/resources/colors_manager.dart';
import '../../../core/resources/font_manager.dart';
import '../../../core/resources/height_manager.dart';
import '../../../core/resources/radius_values_manager.dart';
import '../../../core/resources/string_values.dart';
import '../../../core/resources/width_manager.dart';

class ControlsOfNowPlayingPage extends StatelessWidget {
  const ControlsOfNowPlayingPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: HeightManager.h50,
      width: WidthManagers.w270,
      decoration: BoxDecoration(
        color: ColorsManager.lightPurple,
        borderRadius: BorderRadius.circular(RadiusValuesManager.r11),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.favorite_border, color: ColorsManager.white),
              Text(
                Utils.like,
                style: TextStyle(
                  color: ColorsManager.white,
                  fontSize: FontSizeManagers.f13,
                  fontFamily: FontsManagers.orbitronName,
                ),
              ),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.queue_music, color: ColorsManager.white),
              Text(
                Utils.playList,
                style: TextStyle(
                  color: ColorsManager.white,
                  fontSize: FontSizeManagers.f13,
                  fontFamily: FontsManagers.orbitronName,
                ),
              ),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.download, color: ColorsManager.white),
              Text(
                Utils.download,
                style: TextStyle(
                  color: ColorsManager.white,
                  fontSize: FontSizeManagers.f13,
                  fontFamily: FontsManagers.orbitronName,
                ),
              ),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.more_vert, color: ColorsManager.white),
              Text(
                Utils.more,
                style: TextStyle(
                  color: ColorsManager.white,
                  fontSize: FontSizeManagers.f13,
                  fontFamily: FontsManagers.orbitronName,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
