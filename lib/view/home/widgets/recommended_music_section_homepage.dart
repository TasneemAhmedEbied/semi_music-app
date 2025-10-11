import 'package:flutter/material.dart';

import '../../../core/resources/colors_manager.dart';
import '../../../core/resources/font_manager.dart';
import '../../../core/resources/string_values.dart';

class RecommendedMusicSectionHomepage extends StatelessWidget {
  const RecommendedMusicSectionHomepage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(left: 20, right: 20, bottom: 25),
      child: Text(
        Utils.recommendedMusic,
        style: TextStyle(
          fontFamily: FontsManagers.orbitronName,
          fontSize: FontSizeManagers.f20,
          color: ColorsManager.white,
        ),
      ),
    );
  }
}
