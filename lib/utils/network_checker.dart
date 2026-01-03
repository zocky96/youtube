import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkChecker {
  static final Connectivity _connectivity = Connectivity();

  /// Check if device has internet connection
  static Future<bool> hasConnection() async {
    try {
      final connectivityResult = await _connectivity.checkConnectivity();

      // Check if we have any connection (wifi, mobile, ethernet, etc.)
      if (connectivityResult.contains(ConnectivityResult.none)) {
        return false;
      }

      return true;
    } catch (e) {
      // If there's an error checking connectivity, assume no connection
      return false;
    }
  }

  /// Stream of connectivity changes
  static Stream<List<ConnectivityResult>> get onConnectivityChanged {
    return _connectivity.onConnectivityChanged;
  }

  /// Check if currently connected to WiFi
  static Future<bool> isWifiConnected() async {
    final connectivityResult = await _connectivity.checkConnectivity();
    return connectivityResult.contains(ConnectivityResult.wifi);
  }

  /// Check if currently connected to mobile data
  static Future<bool> isMobileConnected() async {
    final connectivityResult = await _connectivity.checkConnectivity();
    return connectivityResult.contains(ConnectivityResult.mobile);
  }
}
