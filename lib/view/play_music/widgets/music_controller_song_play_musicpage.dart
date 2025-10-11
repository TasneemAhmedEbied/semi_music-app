import 'package:flutter/material.dart';

import '../../../core/resources/colors_manager.dart';
import '../../../core/resources/height_manager.dart';
import '../../../core/resources/padding_manager.dart';
import '../../../core/resources/radius_values_manager.dart';
import '../../../core/resources/width_manager.dart';

class MusicControlSongPlayMusicpage extends StatelessWidget {
  const MusicControlSongPlayMusicpage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(
        horizontal: PaddingManager.p25,
        vertical: PaddingManager.p30
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(
            Icons.shuffle_sharp,
            color: ColorsManager.white,
            size: 35,
          ),
          Container(
            alignment: Alignment.center,
            height: HeightManager.h40,
            width: WidthManagers.w40,
            decoration: BoxDecoration(
              borderRadius: BorderRadiusGeometry.circular(
                RadiusValuesManager.r50,
              ),
              gradient: LinearGradient(
                colors: [Color(0xff854F9F), Color(0xffB1AFE9)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Icon(
              Icons.skip_previous_outlined,
              color: ColorsManager.white,
              size: 30,
            ),
          ),
          InkWell(
            child: Container(

              width: WidthManagers.w61,
              height: HeightManager.h61,
              decoration: BoxDecoration(color: ColorsManager.lightPurple,
                  borderRadius: BorderRadiusGeometry.circular(RadiusValuesManager.r50)
              ),
              child: Icon(Icons.pause,color: ColorsManager.white,),
            ),
          ),
          Container(
            alignment: Alignment.center,
            height: HeightManager.h40,
            width: WidthManagers.w40,
            decoration: BoxDecoration(
              borderRadius: BorderRadiusGeometry.circular(
                RadiusValuesManager.r50,
              ),
              gradient: LinearGradient(
                colors: [Color(0xff854F9F), Color(0xffB1AFE9)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Icon(
              Icons.skip_next_outlined,
              color: ColorsManager.white,
              size: 30,
            ),
          ),
          Icon(
            Icons.repeat,
            color: ColorsManager.white,
            size: 35,
          ),


        ],
      ),
    );
  }
}
