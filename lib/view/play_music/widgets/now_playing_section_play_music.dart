import 'package:flutter/material.dart';

import '../../../core/resources/colors_manager.dart';
import '../../../core/resources/font_manager.dart';
import '../../../core/resources/routes_manager.dart';
import '../../../core/resources/string_values.dart';
import '../../../core/resources/width_manager.dart';

class NowPlayingSectionPlayMusicpage extends StatelessWidget {
  const NowPlayingSectionPlayMusicpage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: () {
            Navigator.of(context).pushNamed(RoutesName.homeRoute);
          },
          iconSize: 20,
          color: ColorsManager.white,
          icon: Icon(Icons.arrow_back_ios_outlined),
        ),
        Text(
          Utils.nowPlaying,
          style: TextStyle(
            fontFamily: FontsManagers.orbitronName,
            color: ColorsManager.white,
            fontSize: FontSizeManagers.f20,
          ),
        ),
        Row(children: [Icon(Icons.share,color: ColorsManager.white,),
          SizedBox(width: WidthManagers.w2,),
          Icon(Icons.more_vert,color: ColorsManager.white,)
        ]),
      ],
    );
  }
}
