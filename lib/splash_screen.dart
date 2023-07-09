import 'package:flutter/material.dart';
import 'package:wallpaper_app/utils/app_colors.dart';
import 'package:wallpaper_app/utils/assets.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool isCallFirstTime = true;
  Image splashLogo = Image.asset(ImagesAsset.splashscreen, fit: BoxFit.cover);

  @override
  void initState() {
    super.initState();

  }



  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(splashLogo.image, context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
          key: const ValueKey("Container"),
          width: double.infinity,
          height: double.infinity,
          decoration:  const BoxDecoration(
            gradient: LinearGradient(
              colors: AppColors.appBarBackGroundLinearColor,
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
          child: splashLogo,
        ),
      )
    ;
  }
}
