import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:wallpaper_app/utils/app_colors.dart';
import 'package:wallpaper_app/utils/app_string.dart';
import 'package:wallpaper_app/utils/navigation_utils/routes.dart';
import 'package:wallpaper_app/utils/utils.dart';
import 'package:wallpaper_app/widget/scroll_effect_widget/scroll_effect.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class WallpaperApp extends StatelessWidget {
  const WallpaperApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      builder: (context, orientation, deviceType) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: AppString.appName,
          initialBinding: AppBidding(),
          initialRoute: Routes.splash,
          getPages: Routes.pages,
          locale: const Locale("en", "US"),
          builder: (context, child) {
            return Container(
              decoration: const BoxDecoration(
                  gradient: LinearGradient(
                colors: AppColors.appBarBackGroundLinearColor,
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              )),
              child: AnnotatedRegion<SystemUiOverlayStyle>(
                value: SystemUiOverlayStyle.light,
                child: ScrollConfiguration(
                  behavior: MyBehavior(),
                  child: GestureDetector(
                    onTap: () {
                      Utils.hideKeyboardInApp(context);
                    },
                    child: child,
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class AppBidding extends Bindings {
  @override
  dependencies() {}
}
