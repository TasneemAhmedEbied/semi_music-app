import 'dart:async';
import 'package:flutter/material.dart';
import 'package:music_app/core/resources/assets_values_manager.dart';
import 'package:music_app/model/recommended_played_model.dart';

import '../../../core/resources/colors_manager.dart';
import '../../../core/resources/font_manager.dart';
import '../../../core/resources/height_manager.dart';
import '../../../core/resources/radius_values_manager.dart';
import '../../../core/resources/string_values.dart';
import '../../../core/resources/width_manager.dart';

class RecommendedMusicItemHomepage extends StatefulWidget {
  const RecommendedMusicItemHomepage({super.key, required this.model});

  final ListRecommendedPlayedModel model;

  @override
  State<RecommendedMusicItemHomepage> createState() =>
      _RecommendedMusicItemHomepageState();
}

class _RecommendedMusicItemHomepageState
    extends State<RecommendedMusicItemHomepage> {
  late Sink inputHeart;
  late Stream<bool> outputHeart;
  late StreamController<bool> controllerHeart;

  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    controllerHeart = StreamController<bool>();
    inputHeart = controllerHeart.sink;
    outputHeart = controllerHeart.stream;
    inputHeart.add(isFavorite);
  }

  @override
  void dispose() {
    inputHeart.close();
    controllerHeart.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(RadiusValuesManager.r90),
          child: Image.asset(
            widget.model.image,
            width: WidthManagers.w73,
            height: HeightManager.h73,
          ),
        ),
        SizedBox(width: WidthManagers.w20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.model.songName,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
                style: TextStyle(
                  fontFamily: FontsManagers.orbitronName,
                  fontSize: FontSizeManagers.f16,
                  color: ColorsManager.white,
                ),
              ),
              SizedBox(height: HeightManager.h1),
              Text(
                widget.model.artistName,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
                style: TextStyle(
                  fontFamily: FontsManagers.orbitronName,
                  fontSize: FontSizeManagers.f13,
                  color: ColorsManager.lightPurple,
                ),
              ),
            ],
          ),
        ),
        const Spacer(),
        SizedBox(width: WidthManagers.w20),
        StreamBuilder<bool>(
          stream: outputHeart,
          builder: (context, snapshot) {
            final fav = snapshot.data ?? false;
            IconData iconType;
            Color iconColor;

            switch (fav) {
              case true:
                iconType = Icons.favorite;
                iconColor = Colors.red;
                break;
              case false:
                iconType = Icons.favorite_border;
                iconColor = ColorsManager.white;
                break;
            }

            return InkWell(
              onTap: () {
                switch (isFavorite) {
                  case true:
                    isFavorite = false;
                    break;
                  case false:
                    isFavorite = true;
                    break;
                }
                inputHeart.add(isFavorite);
              },
              child: Icon(iconType, color: iconColor),
            );
          },
        ),
      ],
    );
  }
}
