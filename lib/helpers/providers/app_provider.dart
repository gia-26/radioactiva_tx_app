import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io';

class AppProvider extends ChangeNotifier {

  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }
  
  // Método genérico para URLs
  static Future<void> _launchUrl(String url, {bool isNative = false}) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: isNative ? LaunchMode.externalNonBrowserApplication : LaunchMode.externalApplication,
      );
    } else {
      throw 'No se pudo abrir $url';
    }
  }

  static Future<void> abrirFacebook(String pageIdOrUsername) async {
    String nativeUrl = Platform.isAndroid 
        ? "fb://facewebmodal/f?href=https://www.facebook.com/$pageIdOrUsername"
        : "fb://profile/$pageIdOrUsername";
    String webUrl = "https://www.facebook.com/$pageIdOrUsername";
    try {
      await _launchUrl(nativeUrl, isNative: true);
    } catch (e) {
      await _launchUrl(webUrl);
    }
  }

  static Future<void> abrirInstagram(String username) async {
    final nativeUrl = "instagram://user?username=$username";
    final webUrl = "https://www.instagram.com/$username";

    try {
      await _launchUrl(nativeUrl, isNative: true);
    } catch (e) {
      await _launchUrl(webUrl);
    }
  }

  static Future<void> abrirTikTok(String username) async {
    final webUrl = "https://www.tiktok.com/@$username";
    await _launchUrl(webUrl);
  }

  static Future<void> abrirYouTube(String channelId) async {
    String url = "https://www.youtube.com/$channelId";
    await _launchUrl(url);
  }

  static Future<void> abrirX(String username) async {
    final nativeUrl = "twitter://user?screen_name=$username";
    final webUrl = "https://twitter.com/$username";

    try {
      await _launchUrl(nativeUrl, isNative: true);
    } catch (e) {
      await _launchUrl(webUrl);
    }
  }

  static Future<void> abrirTelefono(String phoneNumber) async {
    final url = "tel:$phoneNumber";
    await _launchUrl(url);
  }

  static Future<void> abrirSitioWeb(String url) async {
    if (!url.startsWith("http")) url = "https://$url";
    await _launchUrl(url);
  }
}