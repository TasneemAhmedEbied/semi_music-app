import 'package:flutter/material.dart';

import '../../../core/resources/colors_manager.dart';
import '../../../core/resources/font_manager.dart';
import '../../../core/resources/height_manager.dart';
import '../../../core/resources/padding_manager.dart';
import '../../../core/resources/radius_values_manager.dart';
import '../../../core/resources/string_values.dart';
import '../../../core/resources/width_manager.dart';

class CustomSearchTextFieldHomePage extends StatelessWidget {
  const CustomSearchTextFieldHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return    Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
      child: Container(
        width: WidthManagers.w366,
        height: HeightManager.h50,
        decoration: BoxDecoration(
          color: ColorsManager.lightPurple,
          borderRadius: BorderRadius.circular(RadiusValuesManager.r50),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: PaddingManager.p24,
          vertical: PaddingManager.p15,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(
              Icons.search,
              color: ColorsManager.white,
              size: FontSizeManagers.f20,
            ),
            const SizedBox(width: WidthManagers.w8),
            Expanded(
              child: TextField(
                style: const TextStyle(
                  fontSize: FontSizeManagers.f16,
                  color: ColorsManager.white,
                ),
                decoration: const InputDecoration(
                  hintText: Utils.searchSong,
                  hintStyle: TextStyle(
                    fontFamily: FontsManagers.orbitronName,
                    fontSize: FontSizeManagers.f12,
                    color: ColorsManager.white,
                  ),
                  border: InputBorder.none,

                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
