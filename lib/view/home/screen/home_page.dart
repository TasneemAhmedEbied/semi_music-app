import 'package:flutter/material.dart';
import 'package:music_app/controller/home_controller.dart';
import 'package:music_app/core/resources/routes_manager.dart';
import 'package:music_app/core/resources/string_values.dart';
import 'package:music_app/core/resources/width_manager.dart';

import '../../../core/resources/assets_values_manager.dart';
import '../../../core/resources/colors_manager.dart';
import '../../../core/resources/font_manager.dart';
import '../../../core/resources/height_manager.dart';
import '../../../core/resources/padding_manager.dart';
import '../../../core/resources/radius_values_manager.dart';
import '../../../model/recently_played_model.dart';
import '../widgets/custom_item_recently_played_homepage.dart';
import '../widgets/custom_search_textfield_homepage.dart';
import '../widgets/recently_played_section_homepage.dart';
import '../widgets/recommended_music_item_homepage.dart';
import '../widgets/recommended_music_section_homepage.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: ColorsManager.bottomNavigator,
        selectedItemColor: ColorsManager.bottomNavigatorIcon,
        unselectedItemColor: Colors.white,
        showUnselectedLabels: false,
        showSelectedLabels: false,

        items: [
          for (int i = 0; i < HomeController.homeIcon.length; i++)
            BottomNavigationBarItem(
              icon: HomeController.homeIcon[i],
              label: "",
            ),
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: ColorsManager.screenBackgroundGradient,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: HeightManager.h55),
              CustomSearchTextFieldHomePage(),
              SizedBox(height: HeightManager.h36),
              RecentlyPlayedSectionHomeScreen(),
              SizedBox(
                height: HeightManager.h200,
                child: ListView.separated(
                  padding: EdgeInsetsGeometry.only(
                    left: PaddingManager.p15,
                    right: PaddingManager.p10,
                  ),
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) =>
                      InkWell(
                        onTap: () {
                          Navigator.pushNamed(context, RoutesName.playMusicRoute,arguments: index,);
                        },
                        child: CustomItemRecentlyPlayedHomeScreen(
                          model: Utils.listRecentlyPlayed[index],
                        ),
                      ),

                  separatorBuilder: (context, index) =>
                      SizedBox(width: WidthManagers.w17),
                  itemCount: Utils.listRecentlyPlayed.length,
                ),
              ),
              SizedBox(height: HeightManager.h30),
              RecommendedMusicSectionHomepage(),
              ListView.separated(
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: PaddingManager.p24,
                ),
                shrinkWrap: true,
                itemBuilder: (context, index) => RecommendedMusicItemHomepage(
                  model: Utils.recommendedPlayed[index],
                ),
                separatorBuilder: (context, index) =>
                    SizedBox(height: HeightManager.h20),
                itemCount: Utils.recommendedPlayed.length,
                physics: NeverScrollableScrollPhysics(),
              ),
            ],
          ),
        ),
      ),

      // );
    );
  }
}
