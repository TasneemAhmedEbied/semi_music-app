import 'package:flutter/material.dart';
import 'package:music_app/model/recently_played_model.dart';

import '../../../core/resources/assets_values_manager.dart';
import '../../../core/resources/colors_manager.dart';
import '../../../core/resources/font_manager.dart';
import '../../../core/resources/height_manager.dart';
import '../../../core/resources/radius_values_manager.dart';
import '../../../core/resources/routes_manager.dart';

class CustomItemRecentlyPlayedHomeScreen extends StatelessWidget {
  const CustomItemRecentlyPlayedHomeScreen({super.key, required this.model});

  final RecentlyPlayedModel model;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 151,
          height: 151,
          decoration: BoxDecoration(
            color: Colors.white,
            image: DecorationImage(image: AssetImage(model.image)),
            borderRadius: BorderRadius.circular(RadiusValuesManager.r12),
          ),
        ),
        SizedBox(height: HeightManager.h6),
        Text(
          model.songName,
          style: TextStyle(
            fontFamily: FontsManagers.orbitronName,
            fontSize: FontSizeManagers.f16,
            color: ColorsManager.white,
          ),
        ),
        SizedBox(height: HeightManager.h1),
        Text(
          model.artistName,
          style: TextStyle(
            fontFamily: FontsManagers.orbitronName,
            fontSize: FontSizeManagers.f13,
            color: ColorsManager.lightPurple,
          ),
        ),
      ],
    );
  }
}
