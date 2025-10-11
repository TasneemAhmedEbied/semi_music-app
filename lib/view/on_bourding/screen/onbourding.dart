import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:music_app/core/resources/assets_values_manager.dart';
import 'package:music_app/core/resources/colors_manager.dart';
import 'package:music_app/core/resources/font_manager.dart';
import 'package:music_app/core/resources/height_manager.dart';
import 'package:music_app/core/resources/routes_manager.dart';

import '../widgets/image_filter_blur_background_onbourding.dart';

class OnbourdingScreen extends StatelessWidget {
  const OnbourdingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.bottomCenter,
        decoration: BoxDecoration(gradient: ColorsManager.bodyLinearGradient),
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            ImageFilterBlurBackGroundOnBourding(),
            SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      SizedBox(height: HeightManager.h40),
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: TextStyle(
                            fontSize: FontSizeManagers.f50,
                            fontWeight: FontWeight.bold,
                            fontFamily: "Orbitron-bold",
                            color: ColorsManager.white,
                          ),
                          children: [
                            TextSpan(
                              text: "\nMusic",
                              style: TextStyle(color: Color(0xff80CFF2)),
                            ),
                          ],
                          text: "Find Your \nFavourite",
                        ),
                      ),
                      SizedBox(height: 15),
                      Padding(
                        padding: EdgeInsetsGeometry.symmetric(horizontal: 77),
                        child: Text(
                          textAlign: TextAlign.center,
                          "Find Your Latest Favourite Music \nFrom Our Collection",
                          style: TextStyle(
                            color: ColorsManager.white,
                            fontSize: FontSizeManagers.f14,
                            fontFamily: "Orbitron-bold"
                          ),
                        ),
                      ),
                      SizedBox(height: 55),
                      InkWell(
                        onTap:() {
                          Navigator.of(context).pushNamed(RoutesName.homeRoute);
                        } ,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Container(
                              padding: EdgeInsetsGeometry.symmetric(
                                horizontal: 27,
                                vertical: 20,
                              ),
                        
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                gradient: LinearGradient(
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                  colors: [Color(0xff3097C5), Color(0xffffffff)],
                                ),
                        
                                //     shape: RoundedRectangleBorder(
                                //     side: BorderSide(color: Colors.white)
                                // )
                              ),
                              child: Text(
                                "Get Started",
                                style: TextStyle(
                                  color: ColorsManager.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsetsGeometry.symmetric(
                                horizontal: 26,
                                vertical: 18,
                              ),
                        
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                        
                                gradient: LinearGradient(
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                  colors: [Color(0xff80CFF2), Color(0xff2F5D9A)],
                                ),
                                //     shape: RoundedRectangleBorder(
                                //     side: BorderSide(color: Colors.white)
                                // )
                              ),
                              child: Text(
                                "Get Started",
                                style: TextStyle(
                                  color: ColorsManager.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  // Spacer(),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        height: MediaQuery.of(context).size.height * .4,
                        width: double.infinity,
                      ),
                      Positioned(
                        bottom: -71,
                        child: Stack(
                          children: [
                            Image.asset(
                              AssetsValuesManager.onBoardingImage,
                              width: MediaQuery.of(context).size.width,
                              fit: BoxFit.cover,
                            ),
                            Positioned(
                              bottom: 47,
                              child: Container(
                                height:
                                    MediaQuery.of(context).size.height * .21,
                                width: MediaQuery.of(context).size.width,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                    colors: [
                                      ColorsManager.primary1,
                                      ColorsManager.shadowColor.withValues(
                                        alpha: .04,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


