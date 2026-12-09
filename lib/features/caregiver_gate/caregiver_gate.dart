import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../home/world_play.dart';
import '../settings/settings_screen.dart';
import 'caregiver_challenge.dart';

var _gateShowing = false;

Future<bool> showCaregiverGate(BuildContext context) async {
  if (_gateShowing) {
    return false;
  }
  _gateShowing = true;
  try {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (context) => const CaregiverGateDialog(),
    );
    return result ?? false;
  } finally {
    _gateShowing = false;
  }
}

/// Ebeveyn kapısından sonra ayarlar — diğer Mimi oyunlarındaki Büyükler akışı.
Future<void> openGrownUpSettings(BuildContext context) async {
  if (!await showCaregiverGate(context)) {
    return;
  }
  if (!context.mounted) {
    return;
  }
  await Navigator.of(context)
      .push(storybookRoute(context, const SettingsScreen()));
}

class CaregiverGateDialog extends StatefulWidget {
  const CaregiverGateDialog({super.key, this.random});

  final Random? random;

  @override
  State<CaregiverGateDialog> createState() => _CaregiverGateDialogState();
}

class _CaregiverGateDialogState extends State<CaregiverGateDialog> {
  late final Random _random;
  late CaregiverChallenge _challenge;
  String _entry = '';

  @override
  void initState() {
    super.initState();
    _random = widget.random ?? Random();
    _challenge = CaregiverChallenge.generate(_random);
  }

  void _refreshChallenge() {
    setState(() {
      _challenge = CaregiverChallenge.generate(_random);
      _entry = '';
    });
  }

  void _onDigit(int digit) {
    final next = '$_entry$digit';
    if (next.length < 2) {
      setState(() => _entry = next);
      return;
    }
    if (int.parse(next) == _challenge.answer) {
      Navigator.pop(context, true);
      return;
    }
    _refreshChallenge();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final media = MediaQuery.of(context);
    final maxHeight = media.size.height - media.padding.vertical - 32;
    final maxWidth = media.size.width - media.padding.horizontal - 40;
    return Dialog(
      backgroundColor: AppColors.card,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: maxWidth.clamp(280, 420),
          maxHeight: maxHeight,
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.topCenter,
            child: SizedBox(
              width: 320,
              child: _GateChallengeBody(
                title: l10n.caregiver,
                prompt: l10n.caregiverPrompt(
                  _challenge.left,
                  _challenge.right,
                ),
                hint: l10n.caregiverHint,
                entry: _entry,
                onDigit: _onDigit,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GateChallengeBody extends StatelessWidget {
  const _GateChallengeBody({
    required this.title,
    required this.prompt,
    required this.hint,
    required this.entry,
    required this.onDigit,
  });

  final String title;
  final String prompt;
  final String hint;
  final String entry;
  final ValueChanged<int> onDigit;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          prompt,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          hint,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.mutedInk,
          ),
        ),
        const SizedBox(height: 16),
        _AnswerSlots(value: entry),
        const SizedBox(height: 16),
        _DigitPad(
          onDigit: onDigit,
          buttonHeight: AppConstants.minTouchTarget,
        ),
      ],
    );
  }
}

class _AnswerSlots extends StatelessWidget {
  const _AnswerSlots({required this.value});

  final String value;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      label: value.isEmpty ? '—' : value,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _Slot(digit: value.isNotEmpty ? value[0] : ''),
          const SizedBox(width: 10),
          _Slot(digit: value.length > 1 ? value[1] : ''),
        ],
      ),
    );
  }
}

class _Slot extends StatelessWidget {
  const _Slot({required this.digit});

  final String digit;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 56,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.lavender.withValues(alpha: 0.7)),
      ),
      child: Text(
        digit.isEmpty ? '·' : digit,
        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
          color: digit.isEmpty ? AppColors.mutedInk : AppColors.ink,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _DigitPad extends StatelessWidget {
  const _DigitPad({required this.onDigit, this.buttonHeight});

  final ValueChanged<int> onDigit;
  final double? buttonHeight;

  @override
  Widget build(BuildContext context) {
    const rows = [
      [1, 2, 3],
      [4, 5, 6],
      [7, 8, 9],
    ];
    return Column(
      children: [
        for (final row in rows)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                for (final digit in row)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: _DigitButton(
                        digit: digit,
                        onPressed: onDigit,
                        height: buttonHeight,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        Row(
          children: [
            const Spacer(),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: _DigitButton(
                  digit: 0,
                  onPressed: onDigit,
                  height: buttonHeight,
                ),
              ),
            ),
            const Spacer(),
          ],
        ),
      ],
    );
  }
}

class _DigitButton extends StatelessWidget {
  const _DigitButton({
    required this.digit,
    required this.onPressed,
    this.height,
  });

  final int digit;
  final ValueChanged<int> onPressed;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '$digit',
      child: Material(
        color: AppColors.mint,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          key: Key('caregiver-digit-$digit'),
          borderRadius: BorderRadius.circular(18),
          onTap: () => onPressed(digit),
          child: SizedBox(
            height: height ?? AppConstants.minTouchTarget,
            child: Center(
              child: Text(
                '$digit',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
