import 'package:flutter/material.dart';
import 'package:tuduynhi/l10n/app_strings.dart';
import 'package:tuduynhi/services/game_progress_service.dart';
import 'package:tuduynhi/theme/app_assets.dart';
import 'package:tuduynhi/theme/app_colors.dart';
import 'package:tuduynhi/theme/app_typography.dart';
import 'package:tuduynhi/widgets/game_complete_dialog.dart';
import 'package:tuduynhi/widgets/effects.dart';
import 'package:tuduynhi/widgets/game_buttons.dart';
import 'package:tuduynhi/widgets/game_toolbar.dart';
import 'package:tuduynhi/widgets/interactive_mascot_guide.dart';

class _MentalMathProblem {
  const _MentalMathProblem({
    required this.prefix,
    required this.answer,
  });

  /// Phần trước số 5, vd. "4" → 45²
  final String prefix;
  final String answer;

  String get display => '${prefix}5²';
  int get prefixNumber => int.parse(prefix);
}

const _kProblems = [
  _MentalMathProblem(prefix: '4', answer: '2025'),
  _MentalMathProblem(prefix: '3', answer: '1225'),
  _MentalMathProblem(prefix: '2', answer: '625'),
  _MentalMathProblem(prefix: '5', answer: '3025'),
  _MentalMathProblem(prefix: '6', answer: '4225'),
  _MentalMathProblem(prefix: '7', answer: '5625'),
  _MentalMathProblem(prefix: '8', answer: '7225'),
  _MentalMathProblem(prefix: '1', answer: '225'),
  _MentalMathProblem(prefix: '9', answer: '9025'),
  _MentalMathProblem(prefix: '10', answer: '11025'),
];

const _answerTextStyle = TextStyle(
  fontSize: 32,
  fontWeight: FontWeight.bold,
  color: AppColors.primary,
);

class Game7MentalMathScreen extends StatefulWidget {
  const Game7MentalMathScreen({super.key});

  @override
  State<Game7MentalMathScreen> createState() => _Game7MentalMathScreenState();
}

class _Game7MentalMathScreenState extends State<Game7MentalMathScreen> {
  static const _total = 10;
  static const _gameId = 7;

  int _questionIndex = 0;
  bool _checking = false;
  bool _finished = false;
  String _answerValue = '?';
  String _mascotMessage = '';
  int _mascotReveal = 0;

  _MentalMathProblem get _problem => _kProblems[_questionIndex];

  void _showHint() {
    setState(() {
      _mascotMessage = context.s.gameHint(_gameId, _questionIndex);
      _mascotReveal++;
    });
  }

  void _resetInput() => _answerValue = '?';

  void _inputNumber(int num) {
    if (_finished || _checking) return;
    setState(() {
      if (_answerValue == '?') {
        _answerValue = '$num';
      } else if (_answerValue.length < 5) {
        _answerValue += '$num';
      }
    });
  }

  void _clearInput() {
    if (_finished || _checking) return;
    setState(() => _answerValue = '?');
  }

  Future<void> _checkAnswer() async {
    if (_finished || _checking) return;

    if (_answerValue == '?') {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.s.game7EnterAnswer)),
      );
      return;
    }

    if (_answerValue != _problem.answer) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.s.game7WrongHint)),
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
              ? context.s.game7AllDone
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
    final progress = (_questionIndex + 1) / _total;
    final cardTitle = context.s.gameCardTitle(_gameId);
    final mascotMessage = _mascotMessage.isEmpty
        ? context.s.gameWelcome(_gameId)
        : _mascotMessage;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppAssets.bgGame7, fit: BoxFit.cover),
          SafeArea(
            child: Column(
              children: [
                GameToolbar(title: context.s.gameTitle(_gameId)),
                Expanded(
                  child: Stack(
                    children: [
                      SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 88),
                        child: _buildGameCard(progress, cardTitle, canInput),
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

  Widget _buildGameCard(double progress, String cardTitle, bool canInput) {
    final p = _problem;
    final prefix = p.prefixNumber;

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 400),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 22),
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
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: AppColors.onSurfaceVariant, width: 3),
            ),
            child: Text(
              context.s.questionProgress(_questionIndex + 1),
              style: gameButtonTextStyle.copyWith(
                fontSize: 18,
                color: AppColors.onPrimary,
              ),
            ),
          ),
          if (cardTitle.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              cardTitle,
              style: AppTypography.headlineLgMobile.copyWith(
                color: AppColors.primary,
                fontSize: 20,
              ),
            ),
          ],
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.rocket, color: AppColors.primary, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: CandyStripeProgress(value: progress, height: 18),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            key: ValueKey(_questionIndex),
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.primaryContainer,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.onSurface, width: 4),
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.secondaryContainer,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: AppColors.onSurfaceVariant, width: 3),
                  ),
                  child: Text(
                    context.s.game7TopicBadge,
                    style: AppTypography.labelBold.copyWith(
                      color: AppColors.onSecondaryContainer,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  '${p.display} = ?',
                  style: AppTypography.displayHero.copyWith(
                    fontSize: 36,
                    color: AppColors.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _numberBlock(p.prefix),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        '×',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.onPrimaryContainer,
                        ),
                      ),
                    ),
                    _numberBlock('${prefix + 1}'),
                  ],
                ),
                const SizedBox(height: 16),
                _buildAnswerBox(),
              ],
            ),
          ),
          const SizedBox(height: 16),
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

  Widget _numberBlock(String value) {
    return Container(
      width: 72,
      height: 72,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.onSurfaceVariant, width: 3),
      ),
      child: Text(
        value,
        style: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _buildAnswerBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primary, width: 4),
      ),
      child: _answerValue == '?'
          ? const Icon(Icons.question_mark, color: AppColors.outline, size: 32)
          : Text(_answerValue, style: _answerTextStyle),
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
