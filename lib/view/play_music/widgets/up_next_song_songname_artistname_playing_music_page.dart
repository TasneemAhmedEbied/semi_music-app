import 'package:flutter/material.dart';

import '../../../core/resources/assets_values_manager.dart';
import '../../../core/resources/colors_manager.dart';
import '../../../core/resources/font_manager.dart';
import '../../../core/resources/height_manager.dart';
import '../../../core/resources/radius_values_manager.dart';
import '../../../core/resources/string_values.dart';
import '../../../core/resources/width_manager.dart';

class UpNextSongNameArtistNamePlayingMusicPage extends StatelessWidget {
  const UpNextSongNameArtistNamePlayingMusicPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(
            RadiusValuesManager.r10,
          ),
          child: Image.asset(
            AssetsValuesManager.alanWalker,
            height: HeightManager.h60,
            width: WidthManagers.w61,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(width: WidthManagers.w13,),
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(Utils.singMeToSleep,style: TextStyle(color: ColorsManager.white,fontFamily: FontsManagers.orbitronName,fontSize: FontSizeManagers.f16),),
            Text(Utils.alanWalker,style: TextStyle(color: ColorsManager.purple,fontFamily: FontsManagers.orbitronName,fontSize: FontSizeManagers.f13),),

          ],
        ),
        Spacer(),
        Icon(Icons.skip_next_outlined,color: ColorsManager.white,size: 30,)
      ],
    );
  }
}
