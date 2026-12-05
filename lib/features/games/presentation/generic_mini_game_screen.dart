import 'package:flutter/material.dart';

import '../../../app/theme/mimi_colors.dart';
import '../../../core/utils/humanize_id.dart';
import '../../../shared/models/difficulty_level.dart';
import '../engine/game_config.dart';
import '../engine/game_mechanic.dart';
import '../engine/game_state.dart';

/// Scaffold play surface until per-game art and logic ship.
/// Honors PRD: no punishment, neutral try-again, repeatable completion.
class GenericMiniGameScreen extends StatefulWidget {
  const GenericMiniGameScreen({
    super.key,
    required this.config,
    required this.onCompleted,
  });

  final GameConfig config;
  final VoidCallback onCompleted;

  @override
  State<GenericMiniGameScreen> createState() => _GenericMiniGameScreenState();
}

class _GenericMiniGameScreenState extends State<GenericMiniGameScreen> {
  GameFeedbackKind _feedback = GameFeedbackKind.neutral;
  int _step = 0;
  final int _stepsRequired = 2;

  void _onChoice(bool correct) {
    setState(() {
      _feedback = correct ? GameFeedbackKind.correct : GameFeedbackKind.tryAgain;
      if (correct) {
        _step++;
        if (_step >= _stepsRequired) {
          widget.onCompleted();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final title = humanizeId(widget.config.definition.id);
    final options = widget.config.difficulty.optionCount;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          widget.config.definition.mechanicEnum.wireName.replaceAll('_', ' '),
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: MimiColors.text.withValues(alpha: 0.7),
              ),
        ),
        const SizedBox(height: 24),
        Expanded(
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: options <= 2 ? 2 : 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.1,
            ),
            itemCount: options,
            itemBuilder: (context, index) {
              return Material(
                color: MimiColors.surface,
                borderRadius: BorderRadius.circular(20),
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => _onChoice(index == 0),
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: MimiColors.secondary.withValues(alpha: 0.4),
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      Icons.star_rounded,
                      size: 48,
                      color: MimiColors.softPurple.withValues(
                        alpha: 0.5 + index * 0.1,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        if (_feedback == GameFeedbackKind.tryAgain)
          Text(
            'Bir daha deneyelim',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: MimiColors.text,
                ),
          ),
        if (_feedback == GameFeedbackKind.correct)
          Text(
            'Güzel!',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: MimiColors.success,
                ),
          ),
        const SizedBox(height: 16),
      ],
    );
  }
}