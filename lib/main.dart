import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:popcorn_movie_app/screens/welcomescreen.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: !kReleaseMode, // Device preview enabled in debug mode
      builder: (context) => const PopcornMovieApp(),
    ),
  );
}

class PopcornMovieApp extends StatelessWidget {
  const PopcornMovieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Popcorn Movies',

      // Required for DevicePreview
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,

      home: const Welcomescreen(),
    );
  }
}