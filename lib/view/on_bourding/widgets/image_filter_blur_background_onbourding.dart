import 'dart:ui';

import 'package:flutter/material.dart';

class ImageFilterBlurBackGroundOnBourding extends StatelessWidget {
  const ImageFilterBlurBackGroundOnBourding({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: 350, sigmaY: 350),
      child: Container(
        height: MediaQuery.of(context).size.width,
        width: MediaQuery.of(context).size.width,
        decoration: ShapeDecoration(
          shape: OvalBorder(),
          // borderRadius: BorderRadiusGeometry.all(Radius.circular(1000)),
          gradient: LinearGradient(
            begin: Alignment.center,
            end: Alignment.bottomCenter,
            colors: [Color(0xff3097C5), Color(0xffB1AFE9)],
          ),
        ),
        child: Stack(
          children: [Image.asset("assets/images/onbourding.png")],
        ),
      ),
    );
  }
}
