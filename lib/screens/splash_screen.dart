import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:youtube/config/app_colors.dart';
import 'package:youtube/screens/youtube_webview.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Wait 2 seconds for splash screen visibility
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // Navigate directly to YouTube WebView
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const YouTubeWebView()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App Logo
            Image.asset('assets/logo.png', width: 120, height: 120),
            const SizedBox(height: 24),

            // App Name
            const Text(
              'ZockyTube',
              style: TextStyle(
                color: Colors.black,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 48),

            // Loading Spinner
            const SpinKitFadingCircle(color: AppColors.youtubeRed, size: 50.0),
          ],
        ),
      ),
    );
  }
}
