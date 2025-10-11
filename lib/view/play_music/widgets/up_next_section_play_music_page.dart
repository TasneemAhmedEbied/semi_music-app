import 'package:flutter/material.dart';

import '../../../core/resources/colors_manager.dart';
import '../../../core/resources/font_manager.dart';
import '../../../core/resources/height_manager.dart';
import '../../../core/resources/radius_values_manager.dart';
import '../../../core/resources/string_values.dart';
import '../../../core/resources/width_manager.dart';

class UpNextSectionPlayMusicPage extends StatelessWidget {
  const UpNextSectionPlayMusicPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          Utils.upNext,
          style: TextStyle(
            fontSize: FontSizeManagers.f14,
            fontFamily: FontsManagers.orbitronName,
            color: ColorsManager.white,
          ),
        ),
        InkWell(
          child: Container(
            alignment: Alignment.center,
            height: HeightManager.h25,
            width: WidthManagers.w67,
            decoration: BoxDecoration(
              color: ColorsManager.purple,
              borderRadius: BorderRadius.circular(RadiusValuesManager.r15),

            ),
            child: Text(Utils.queue,style: TextStyle(color: ColorsManager.white,fontFamily: FontsManagers.orbitronName,fontSize: FontSizeManagers.f13),),
          ),
        )
      ],
    );
  }
}
