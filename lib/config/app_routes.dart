import 'package:flutter/material.dart';
import 'package:youtube/screens/splash_screen.dart';
import 'package:youtube/screens/youtube_webview.dart';

class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      splash: (context) => const SplashScreen(),
      home: (context) => const YouTubeWebView(),
    };
  }
}
