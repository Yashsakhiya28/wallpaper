import 'dart:async';
import 'package:flutter/material.dart';
import 'package:wallpaper_app/wallpaper.dart';
import 'package:wallpaper_app/utils/app_preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await AppPreference.initMySharedPreferences();
  runApp(const WallpaperApp());
}
