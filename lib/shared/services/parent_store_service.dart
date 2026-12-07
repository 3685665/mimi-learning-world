import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_constants.dart';
import '../../core/l10n/learn_copy.dart';

/// Opens the platform store listing / review flow and shares a store link.
abstract final class ParentStoreService {
  static String shareUrl(String localeName) {
    if (!kIsWeb && Platform.isIOS) {
      return AppConstants.iosAppStoreListingUrl;
    }
    return AppConstants.playStoreListingUrl;
  }

  static Future<void> rateOnStore(String localeName) async {
    if (kIsWeb) {
      await _openUri(AppConstants.playStoreListingUrl);
      return;
    }
    if (Platform.isAndroid) {
      final id = AppConstants.androidApplicationId;
      final market = Uri.parse('market://details?id=$id');
      if (await canLaunchUrl(market)) {
        await launchUrl(market, mode: LaunchMode.externalApplication);
        return;
      }
      await _openUri(AppConstants.playStoreListingUrl);
      return;
    }
    if (Platform.isIOS) {
      final numericId = AppConstants.iosAppStoreNumericId;
      if (numericId.isNotEmpty) {
        await _openUri(
          'https://apps.apple.com/app/id$numericId?action=write-review',
        );
        return;
      }
      await _openUri(AppConstants.iosAppStoreListingUrl);
    }
  }

  static Future<void> shareApp(String localeName) async {
    final url = shareUrl(localeName);
    final body = LearnCopy.text(localeName, 'parentShareBlurb')
        .replaceAll('{appName}', AppConstants.appName)
        .replaceAll('{url}', url);
    await SharePlus.instance.share(
      ShareParams(text: body, subject: AppConstants.appName),
    );
  }

  static Future<void> _openUri(String raw) async {
    final uri = Uri.parse(raw);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw const ParentStoreLaunchException();
    }
  }
}

class ParentStoreLaunchException implements Exception {
  const ParentStoreLaunchException();
}