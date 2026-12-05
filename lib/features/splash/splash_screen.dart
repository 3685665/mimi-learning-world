import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../app/theme/mimi_colors.dart';
import '../../data/repositories/child_profile_repository.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  String? _statusMessage;

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(milliseconds: 600), _bootstrap);
  }

  Future<void> _bootstrap() async {
    if (!mounted) return;

    try {
      await ref
          .read(childProfileRepositoryProvider)
          .ensureDefaultProfile()
          .timeout(const Duration(seconds: 12));
    } on TimeoutException {
      if (kDebugMode) {
        debugPrint('Splash: profile bootstrap timed out (web DB?)');
      }
    } catch (error, stack) {
      if (kDebugMode) {
        debugPrint('Splash: profile bootstrap failed: $error\n$stack');
      }
    }

    if (!mounted) return;

    final prefs = await SharedPreferences.getInstance();
    final onboardingDone = prefs.getBool('onboarding_complete') ?? false;

    if (!mounted) return;

    if (!onboardingDone) {
      context.go('/onboarding');
      return;
    }

    context.go('/profiles');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MimiColors.background,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.eco_rounded, size: 72, color: MimiColors.primary),
            const SizedBox(height: 16),
            Text(
              'Mimi Learning World',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            if (_statusMessage != null) ...[
              const SizedBox(height: 12),
              Text(_statusMessage!, textAlign: TextAlign.center),
            ],
          ],
        ),
      ),
    );
  }
}