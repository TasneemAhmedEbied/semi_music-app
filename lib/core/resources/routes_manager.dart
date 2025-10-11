import 'package:flutter/material.dart';
import 'package:music_app/view/home/screen/home_page.dart';
import 'package:music_app/view/on_bourding/screen/onbourding.dart';
import 'package:music_app/view/play_music/screen/play_music.dart';

import '../screens/unknown_route.dart';

class RoutesManager {
  RoutesManager._();

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    Widget page;
    switch (settings.name) {
      case RoutesName.onBoardingRoute:
        page = OnbourdingScreen();
      case RoutesName.homeRoute:
        page = HomePage();
      case RoutesName.playMusicRoute:
        page = PlayMusic();

        default:
          page = UnknownRoute();
         
    }
    return MaterialPageRoute(builder:(context) => page,settings:settings );
  }
}

class RoutesName {
  RoutesName._();

  static const String onBoardingRoute = "/";
  static const String homeRoute = "/home";
  static const String playMusicRoute = "/playMusic";
}
