
import 'package:get/get.dart';

mixin Routes {
  static const defaultTransition = Transition.fadeIn;

  static const String splash = '/splash';
  static const String homeScreen = '/home';

  static List<GetPage<dynamic>> pages = [
    // GetPage<dynamic>(
    //   name: splash,
    //   page: () => const SplashScreen(),
    //   transition: defaultTransition,
    // ),
    // GetPage<dynamic>(
    //   name: homeScreen,
    //   page: () => const HomeScreen(),
    //   transition: defaultTransition,
    // ),

  ];
}
