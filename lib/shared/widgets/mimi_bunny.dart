import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/l10n/generated/app_localizations.dart';
import '../../core/theme/app_motion.dart';
import '../../domain/models/mimi_mood.dart';

class MimiBunny extends StatefulWidget {
  const MimiBunny({
    super.key,
    required this.mood,
    required this.motion,
    this.size = 120,
  });

  final MimiMood mood;
  final AppMotion motion;
  final double size;

  @override
  State<MimiBunny> createState() => _MimiBunnyState();
}

class _MimiBunnyState extends State<MimiBunny> {
  static const _idle = [
    'assets/images/ui/mimi/idle_1.webp',
    'assets/images/ui/mimi/idle_2.webp',
    'assets/images/ui/mimi/idle_3.webp',
    'assets/images/ui/mimi/idle_5.webp',
    'assets/images/ui/mimi/idle_4.webp',
    'assets/images/ui/mimi/idle_5.webp',
    'assets/images/ui/mimi/idle_6.webp',
  ];

  static const _idleHold = [
    Duration(milliseconds: 220),
    Duration(milliseconds: 220),
    Duration(milliseconds: 220),
    Duration(milliseconds: 180),
    Duration(milliseconds: 90),
    Duration(milliseconds: 180),
    Duration(milliseconds: 220),
  ];

  static const _encourage = [
    'assets/images/ui/mimi/encourage_1.webp',
    'assets/images/ui/mimi/encourage_2.webp',
  ];

  static const _celebrate = [
    'assets/images/ui/mimi/cele_1.webp',
    'assets/images/ui/mimi/cele_2.webp',
    'assets/images/ui/mimi/cele_3.webp',
    'assets/images/ui/mimi/cele_2.webp',
  ];

  static const _sleep = [
    'assets/images/ui/mimi/sleep_1.webp',
    'assets/images/ui/mimi/sleep_2.webp',
  ];

  Timer? _timer;
  int _index = 0;

  List<String> get _frames {
    return switch (widget.mood) {
      MimiMood.idle || MimiMood.happy => _idle,
      MimiMood.encouraging => _encourage,
      MimiMood.celebrating => _celebrate,
      MimiMood.sleeping => _sleep,
    };
  }

  List<Duration> get _holds {
    return switch (widget.mood) {
      MimiMood.idle || MimiMood.happy => _idleHold,
      MimiMood.encouraging => const [
        Duration(milliseconds: 420),
        Duration(milliseconds: 420),
      ],
      MimiMood.celebrating => const [
        Duration(milliseconds: 180),
        Duration(milliseconds: 220),
        Duration(milliseconds: 180),
        Duration(milliseconds: 180),
      ],
      MimiMood.sleeping => const [
        Duration(milliseconds: 760),
        Duration(milliseconds: 760),
      ],
    };
  }

  @override
  void initState() {
    super.initState();
    _start();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    for (final path in {..._idle, ..._encourage, ..._celebrate, ..._sleep}) {
      precacheImage(AssetImage(path), context);
    }
  }

  @override
  void didUpdateWidget(covariant MimiBunny oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.mood != widget.mood ||
        oldWidget.motion.isQuiet != widget.motion.isQuiet) {
      _index = 0;
      _start();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _start() {
    _timer?.cancel();
    if (widget.motion.isQuiet || _frames.length < 2) {
      return;
    }
    _tick();
  }

  void _tick() {
    _timer = Timer(_holds[_index % _holds.length], () {
      if (!mounted) {
        return;
      }
      setState(() => _index = (_index + 1) % _frames.length);
      _tick();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final label = switch (widget.mood) {
      MimiMood.idle => l10n.mimiIdleLabel,
      MimiMood.happy => l10n.mimiHappyLabel,
      MimiMood.encouraging => l10n.mimiEncourageLabel,
      MimiMood.celebrating => l10n.mimiCelebrateLabel,
      MimiMood.sleeping => l10n.mimiSleepLabel,
    };
    final frames = _frames;
    final path = frames[_index % frames.length];

    return Semantics(
      label: label,
      image: true,
      child: Image.asset(
        path,
        width: widget.size,
        height: widget.size,
        fit: BoxFit.contain,
        filterQuality: FilterQuality.high,
        gaplessPlayback: true,
        excludeFromSemantics: true,
      ),
    );
  }
}
