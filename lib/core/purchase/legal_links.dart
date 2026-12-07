import 'package:url_launcher/url_launcher.dart';

import '../constants/app_constants.dart';

/// The privacy policy and terms both stores expect next to a purchase button.
///
/// These open in the system browser, outside the app, which is also what keeps
/// a child from wandering the web from inside a game: the caregiver gate sits
/// in front of every screen that shows them.
abstract final class LegalLinks {
  static bool get hasPrivacyPolicy => AppConstants.privacyPolicyUrl.isNotEmpty;

  static bool get hasTerms => AppConstants.termsOfUseUrl.isNotEmpty;

  static Future<void> openPrivacyPolicy() =>
      _open(AppConstants.privacyPolicyUrl);

  static Future<void> openTerms() => _open(AppConstants.termsOfUseUrl);

  static Future<void> _open(String url) async {
    if (url.isEmpty) {
      return;
    }
    try {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (_) {
      // A device with no browser is not a reason to crash a purchase screen.
    }
  }
}
