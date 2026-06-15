import 'package:flutter/material.dart';
import 'package:tuduynhi/l10n/app_strings.dart';
import 'package:tuduynhi/services/game_progress_service.dart';
import 'package:tuduynhi/theme/app_assets.dart';
import 'package:tuduynhi/theme/app_colors.dart';
import 'package:tuduynhi/theme/app_typography.dart';
import 'package:tuduynhi/widgets/game_complete_dialog.dart';
import 'package:tuduynhi/widgets/game_buttons.dart';
import 'package:tuduynhi/widgets/game_toolbar.dart';
import 'package:tuduynhi/widgets/interactive_mascot_guide.dart';

class _PyramidProblem {
  const _PyramidProblem({
    required this.top,
    required this.left,
    required this.right,
    required this.answer,
    this.missingOnLeft = true,
  });

  final int top;
  final int? left;
  final int? right;
  final String answer;
  final bool missingOnLeft;
}

const _kProblems = [
  _PyramidProblem(
    top: 15,
    left: null,
    right: 8,
    answer: '7',
    missingOnLeft: true,
  ),
  _PyramidProblem(
    top: 12,
    left: 5,
    right: null,
    answer: '7',
    missingOnLeft: false,
  ),
  _PyramidProblem(
    top: 20,
    left: null,
    right: 12,
    answer: '8',
    missingOnLeft: true,
  ),
  _PyramidProblem(
    top: 18,
    left: 9,
    right: null,
    answer: '9',
    missingOnLeft: false,
  ),
  _PyramidProblem(
    top: 25,
    left: null,
    right: 10,
    answer: '15',
    missingOnLeft: true,
  ),
  _PyramidProblem(
    top: 14,
    left: 6,
    right: null,
    answer: '8',
    missingOnLeft: false,
  ),
  _PyramidProblem(
    top: 30,
    left: null,
    right: 18,
    answer: '12',
    missingOnLeft: true,
  ),
  _PyramidProblem(
    top: 11,
    left: 4,
    right: null,
    answer: '7',
    missingOnLeft: false,
  ),
  _PyramidProblem(
    top: 16,
    left: null,
    right: 9,
    answer: '7',
    missingOnLeft: true,
  ),
  _PyramidProblem(
    top: 22,
    left: 13,
    right: null,
    answer: '9',
    missingOnLeft: false,
  ),
];

const _blockTextStyle = TextStyle(
  fontSize: 32,
  fontWeight: FontWeight.bold,
  color: AppColors.primary,
);

class Game3PyramidScreen extends StatefulWidget {
  const Game3PyramidScreen({super.key});

  @override
  State<Game3PyramidScreen> createState() => _Game3PyramidScreenState();
}

class _Game3PyramidScreenState extends State<Game3PyramidScreen> {
  static const _total = 10;
  static const _gameId = 3;

  int _questionIndex = 0;
  bool _checking = false;
  bool _finished = false;
  String _missingValue = '?';
  String _mascotMessage = '';
  int _mascotReveal = 0;

  _PyramidProblem get _problem => _kProblems[_questionIndex];

  void _showHint() {
    setState(() {
      _mascotMessage = context.s.gameHint(_gameId, _questionIndex);
      _mascotReveal++;
    });
  }

  void _resetInput() => _missingValue = '?';

  void _inputNumber(int num) {
    if (_finished || _checking) return;
    setState(() {
      if (_missingValue == '?') {
        _missingValue = '$num';
      } else if (_missingValue.length < 2) {
        _missingValue += '$num';
      }
    });
  }

  void _clearInput() {
    if (_finished || _checking) return;
    setState(() => _missingValue = '?');
  }

  Future<void> _checkAnswer() async {
    if (_finished || _checking) return;

    if (_missingValue == '?') {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.s.game3EnterMissing)),
      );
      return;
    }

    if (_missingValue != _problem.answer) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.s.snackWrong)),
      );
      return;
    }

    await GameProgressService.instance.recordCorrect(gameId: _gameId);
    if (!mounted) return;
    setState(() => _checking = true);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _questionIndex + 1 >= _total
              ? context.s.snackAllDone
              : context.s.snackCorrect,
        ),
        duration: const Duration(milliseconds: 1200),
      ),
    );

    await Future<void>.delayed(const Duration(milliseconds: 1300));
    if (!mounted) return;

    if (_questionIndex + 1 >= _total) {
      setState(() {
        _finished = true;
        _checking = false;
      });
      await presentGameCompleteDialog(context: context, gameId: _gameId);
      return;
    }

    setState(() {
      _questionIndex++;
      _checking = false;
      _resetInput();
      _mascotMessage = context.s.gameWelcome(_gameId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final canInput = !_finished && !_checking;
    final progress = context.s.questionProgress(_questionIndex + 1);
    final cardTitle = context.s.gameCardTitle(_gameId);
    final cardSubtitle = context.s.gameCardSubtitle(_gameId);
    final mascotMessage = _mascotMessage.isEmpty
        ? context.s.gameWelcome(_gameId)
        : _mascotMessage;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppAssets.bgGame3, fit: BoxFit.cover),
          SafeArea(
            child: Column(
              children: [
                GameToolbar(title: context.s.gameTitle(_gameId)),
                Expanded(
                  child: Stack(
                    children: [
                      SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 88),
                        child: _buildGameCard(
                          progress,
                          cardTitle,
                          cardSubtitle,
                          canInput,
                        ),
                      ),
                      InteractiveMascotGuide(
                        message: mascotMessage,
                        mascotSize: 64,
                        revealTrigger: _mascotReveal,
                        autoHideAfter: const Duration(seconds: 8),
                      ),
                    ],
                  ),
                ),
                _buildKeypad(canInput),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGameCard(
    String progress,
    String cardTitle,
    String? cardSubtitle,
    bool canInput,
  ) {
    final p = _problem;
    final leftLabel = p.missingOnLeft ? _missingValue : '${p.left}';
    final rightLabel = p.missingOnLeft ? '${p.right}' : _missingValue;

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 400),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.onSecondaryFixedVariant, width: 4),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            offset: const Offset(0, 6),
            blurRadius: 12,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.secondaryContainer,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: AppColors.onSecondaryFixedVariant, width: 3),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.task_alt, size: 18, color: Color(0xFF6E5C00)),
                const SizedBox(width: 6),
                Text(progress, style: gameButtonTextStyle.copyWith(fontSize: 18)),
              ],
            ),
          ),
          if (cardTitle.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              cardTitle,
              textAlign: TextAlign.center,
              style: AppTypography.headlineLgMobile.copyWith(
                color: AppColors.primary,
                fontSize: 22,
              ),
            ),
          ],
          if (cardSubtitle != null) ...[
            const SizedBox(height: 8),
            Text(
              cardSubtitle,
              style: AppTypography.bodyMain.copyWith(color: AppColors.onSurfaceVariant),
            ),
          ],
          const SizedBox(height: 24),
          Column(
            key: ValueKey(_questionIndex),
            children: [
              _pyramidBlock('${p.top}', fixed: true),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _pyramidBlock(
                    leftLabel,
                    highlight: p.missingOnLeft,
                  ),
                  const SizedBox(width: 32),
                  _pyramidBlock(
                    rightLabel,
                    highlight: !p.missingOnLeft,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          GamePillButton(
            label: context.s.hintButton,
            icon: Icons.lightbulb,
            backgroundColor: AppColors.tertiaryContainer,
            textColor: AppColors.onTertiaryContainer,
            onPressed: canInput ? _showHint : null,
          ),
        ],
      ),
    );
  }

  Widget _pyramidBlock(String value, {bool highlight = false, bool fixed = false}) {
    return Container(
      width: 80,
      height: 80,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: fixed
            ? AppColors.primaryContainer
            : highlight
                ? Colors.white
                : AppColors.primaryContainer,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: highlight ? AppColors.primary : AppColors.onSurfaceVariant,
          width: highlight ? 4 : 3,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            offset: const Offset(0, 4),
            blurRadius: 0,
          ),
        ],
      ),
      child: Text(
        value,
        style: _blockTextStyle.copyWith(
          color: highlight ? AppColors.primary : AppColors.secondaryFixed,
        ),
      ),
    );
  }

  Widget _buildKeypad(bool canInput) {
    const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 0];
    final checkLabel = _checking
        ? '...'
        : (_finished ? context.s.dialogBackToMap : context.s.checkButton);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainerHighest,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        border: Border(top: BorderSide(color: AppColors.onSurfaceVariant, width: 3)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var row = 0; row < 2; row++)
            Row(
              children: [
                for (var col = 0; col < 5; col++)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: GameNumButton(
                        label: '${numbers[row * 5 + col]}',
                        onPressed: canInput
                            ? () => _inputNumber(numbers[row * 5 + col])
                            : null,
                      ),
                    ),
                  ),
              ],
            ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: GamePillButton(
                    label: context.s.deleteButton,
                    icon: Icons.backspace_outlined,
                    backgroundColor: AppColors.errorContainer,
                    textColor: AppColors.onErrorContainer,
                    onPressed: canInput ? _clearInput : null,
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: GamePillButton(
                    label: checkLabel,
                    backgroundColor: AppColors.primaryContainer,
                    textColor: AppColors.onPrimaryContainer,
                    fontSize: 17,
                    onPressed: _checking
                        ? null
                        : (_finished
                            ? () => onGameFinishedAction(context: context)
                            : _checkAnswer),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
