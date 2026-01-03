import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:youtube/config/app_colors.dart';

class YouTubeWebView extends StatefulWidget {
  const YouTubeWebView({super.key});

  @override
  State<YouTubeWebView> createState() => _YouTubeWebViewState();
}

class _YouTubeWebViewState extends State<YouTubeWebView> {
  InAppWebViewController? _webViewController;
  late PullToRefreshController _pullToRefreshController;
  double _progress = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    // Initialize pull-to-refresh controller
    _pullToRefreshController = PullToRefreshController(
      settings: PullToRefreshSettings(color: AppColors.youtubeRed),
      onRefresh: () async {
        if (_webViewController != null) {
          _webViewController!.reload();
        }
      },
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // App Logo
            Image.asset('assets/logo.png', width: 80, height: 80),
            const SizedBox(height: 16),

            // App Name
            const Text(
              'ZockyTube',
              style: TextStyle(
                color: Colors.black,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            // Version
            const Text(
              'Version 1.0.0',
              style: TextStyle(color: Colors.black, fontSize: 14),
            ),
            const SizedBox(height: 16),

            // Developer
            const Text(
              'Developed by',
              style: TextStyle(color: Colors.black, fontSize: 12),
            ),
            const SizedBox(height: 4),
            const Text(
              'Renaldo Zocky Desir',
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text(
              'OK',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        // Try to go back in WebView history
        if (_webViewController != null) {
          final canGoBack = await _webViewController!.canGoBack();
          if (canGoBack) {
            await _webViewController!.goBack();
            return;
          }
        }

        // Exit app if can't go back
        if (context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.darkBackground,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: const Text('ZockyTube', style: TextStyle(color: Colors.black)),
          actions: [
            IconButton(
              icon: const Icon(Icons.info_outline, color: Colors.black),
              onPressed: _showAboutDialog,
              tooltip: 'About',
            ),
          ],
        ),
        body: Column(
          children: [
            // Progress bar
            if (_isLoading)
              LinearProgressIndicator(
                value: _progress == 0 ? null : _progress,
                backgroundColor: AppColors.darkSurface,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  AppColors.youtubeRed,
                ),
                minHeight: 3,
              ),

            // WebView
            Expanded(
              child: InAppWebView(
                initialUrlRequest: URLRequest(
                  url: WebUri(
                    "https://m.youtube.com",
                  ), // Mobile version loads better
                ),
                pullToRefreshController: _pullToRefreshController,
                initialSettings: InAppWebViewSettings(
                  javaScriptEnabled: true,
                  domStorageEnabled: true,
                  mediaPlaybackRequiresUserGesture: false,
                  allowsInlineMediaPlayback: true,
                  userAgent:
                      "Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.120 Mobile Safari/537.36",
                ),
                onWebViewCreated: (controller) {
                  _webViewController = controller;
                  debugPrint('WebView created');
                },
                onLoadStart: (controller, url) {
                  debugPrint('Started loading: $url');
                  setState(() {
                    _isLoading = true;
                    _progress = 0;
                  });
                },
                onLoadStop: (controller, url) async {
                  debugPrint('Finished loading: $url');
                  _pullToRefreshController.endRefreshing();
                  setState(() {
                    _isLoading = false;
                    _progress = 1.0;
                  });
                },
                onProgressChanged: (controller, progress) {
                  setState(() {
                    _progress = progress / 100;
                  });
                },
                onConsoleMessage: (controller, consoleMessage) {
                  debugPrint('Console: ${consoleMessage.message}');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
