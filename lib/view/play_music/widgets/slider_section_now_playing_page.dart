import 'package:flutter/material.dart';

import '../../../core/resources/colors_manager.dart';

class SliderSectionNowPlayingPage extends StatelessWidget {
  const SliderSectionNowPlayingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SliderTheme(
      data: SliderThemeData(
        trackShape: RoundedRectSliderTrackShape(),
        trackHeight: 7,
        thumbShape: RoundSliderOverlayShape(),

        inactiveTrackColor: ColorsManager.lightBlue,
      ),
      child: Slider(
        value: 0.3,
        activeColor: ColorsManager.lightPurple,
        autofocus: true,
        onChanged: (value) {},
      ),
    );
  }
}
