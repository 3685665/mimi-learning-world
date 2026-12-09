import 'package:flutter/material.dart';

abstract final class AppConstants {
  static const appName = 'Mimi Learning World';
  static const defaultLocaleCode = 'en';
  static const minTouchTarget = 56.0;

  static const supportedLocales = <Locale>[
    Locale('en'),
    Locale('tr'),
    Locale('zh'),
    Locale('hi'),
    Locale('es'),
    Locale('fr'),
    Locale('ar'),
    Locale('bn'),
    Locale('pt'),
    Locale('ru'),
    Locale('ur'),
  ];

  static const languageNames = <String, String>{
    'en': 'English',
    'tr': 'Türkçe',
    'zh': '中文',
    'hi': 'हिन्दी',
    'es': 'Español',
    'fr': 'Français',
    'ar': 'العربية',
    'bn': 'বাংলা',
    'pt': 'Português',
    'ru': 'Русский',
    'ur': 'اردو',
  };

  static const rtlLanguages = {'ar', 'ur'};

  /// Both stores require these to be reachable from inside an app that sells
  /// anything. Published from `docs/` via Firebase Hosting — see
  /// `store/legal-hosting.md` and `tool/deploy_legal_site.ps1`.
  static const privacyPolicyUrl =
      'https://mimi-kids-legal.web.app/privacy/';
  static const termsOfUseUrl =
      'https://mimi-kids-legal.web.app/terms/';

  static const supportEmail = 'caasoftwaretecnologies@gmail.com';

  static const storeDeveloperName = 'CAA Software Technologies';
  static const legalEntityName = 'CEYLAN AVCI';
  static const legalEntityAddress =
      'Tozkoparan Mah. (Merkez) Metro Sokak, Türkiye';

  static const androidApplicationId = 'com.mimikids.mimi_learning_world';
  static const iosBundleId = 'com.mimikids.mimi_learning_world';

  /// Apple App Store numeric ID — set after the app is live (App Store Connect).
  static const iosAppStoreNumericId = '';

  static String get playStoreListingUrl =>
      'https://play.google.com/store/apps/details?id=$androidApplicationId';

  static String get iosAppStoreListingUrl {
    if (iosAppStoreNumericId.isNotEmpty) {
      return 'https://apps.apple.com/app/id$iosAppStoreNumericId';
    }
    return 'https://apps.apple.com/us/search?term=${Uri.encodeComponent(appName)}';
  }
}