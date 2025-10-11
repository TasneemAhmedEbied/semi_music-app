import 'package:flutter/material.dart';

import '../../../core/resources/colors_manager.dart';
import '../../../core/resources/height_manager.dart';
import '../../../core/resources/radius_values_manager.dart';
import '../../../core/resources/width_manager.dart';

class ShadowOfSongPlayingMusicPage extends StatelessWidget {
  const ShadowOfSongPlayingMusicPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorsManager.white.withValues(alpha: .05),
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(
            RadiusValuesManager.r20,
          ),
          bottomLeft: Radius.circular(
            RadiusValuesManager.r20,
          ),
        ),
      ),
      width: WidthManagers.w200,
      height: HeightManager.h15,
    );
  }
}
