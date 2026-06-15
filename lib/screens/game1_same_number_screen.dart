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

class _SameNumberProblem {
  const _SameNumberProblem({
    required this.leftOps,
    required this.rightOps,
    required this.answer,
  });

  final List<String> leftOps;
  final List<String> rightOps;
  final String answer;
}

const _kProblems = [
  _SameNumberProblem(
    leftOps: ['÷', '4'],
    rightOps: ['-', '24'],
    answer: '32',
  ),
  _SameNumberProblem(
    leftOps: ['÷', '2'],
    rightOps: ['-', '16'],
    answer: '32',
  ),
  _SameNumberProblem(
    leftOps: ['×', '2'],
    rightOps: ['+', '18'],
    answer: '18',
  ),
  _SameNumberProblem(
    leftOps: ['+', '6'],
    rightOps: ['×', '2'],
    answer: '6',
  ),
  _SameNumberProblem(
    leftOps: ['÷', '3'],
    rightOps: ['-', '12'],
    answer: '18',
  ),
  _SameNumberProblem(
    leftOps: ['×', '3'],
    rightOps: ['+', '24'],
    answer: '12',
  ),
  _SameNumberProblem(
    leftOps: ['-', '7'],
    rightOps: ['÷', '2'],
    answer: '14',
  ),
  _SameNumberProblem(
    leftOps: ['÷', '5'],
    rightOps: ['-', '32'],
    answer: '40',
  ),
  _SameNumberProblem(
    leftOps: ['×', '4'],
    rightOps: ['+', '45'],
    answer: '15',
  ),
  _SameNumberProblem(
    leftOps: ['+', '10'],
    rightOps: ['×', '3'],
    answer: '5',
  ),
];

class Game1SameNumberScreen extends StatefulWidget {
  const Game1SameNumberScreen({super.key});

  @override
  State<Game1SameNumberScreen> createState() => _Game1SameNumberScreenState();
}

class _Game1SameNumberScreenState extends State<Game1SameNumberScreen> {
  static const _total = 10;
  static const _gameId = 1;

  int _questionIndex = 0;
  bool _checking = false;
  bool _finished = false;
  int _activeBox = -1;
  final _values = <String>['?', '?'];
  String _mascotMessage = '';
  int _mascotReveal = 0;

  _SameNumberProblem get _problem => _kProblems[_questionIndex];

  void _showHint() {
    setState(() {
      _mascotMessage = context.s.gameHint(_gameId, _questionIndex);
      _mascotReveal++;
    });
  }

  void _resetInputs() {
    _activeBox = -1;
    _values[0] = '?';
    _values[1] = '?';
  }

  void _selectBox(int index) => setState(() => _activeBox = index);

  void _inputNumber(int num) {
    if (_finished || _checking) return;
    if (_activeBox < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.s.game1SelectCell)),
      );
      return;
    }
    setState(() {
      if (_values[_activeBox] == '?') {
        _values[_activeBox] = '$num';
      } else if (_values[_activeBox].length < 2) {
        _values[_activeBox] += '$num';
      }
    });
  }

  void _clearInput() {
    if (_finished || _checking || _activeBox < 0) return;
    setState(() => _values[_activeBox] = '?');
  }

  Future<void> _checkAnswer() async {
    if (_finished || _checking) return;

    final answer = _problem.answer;
    final correct = _values[0] == answer && _values[1] == answer;

    if (!correct) {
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
      _resetInputs();
      _mascotMessage = context.s.gameWelcome(_gameId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final progress = context.s.questionProgress(_questionIndex + 1);
    final canInput = !_finished && !_checking;
    final cardTitle = context.s.gameCardTitle(_gameId);
    final mascotMessage = _mascotMessage.isEmpty
        ? context.s.gameWelcome(_gameId)
        : _mascotMessage;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppAssets.bgGame1, fit: BoxFit.cover),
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

  Widget _buildGameCard(String progress, String cardTitle, bool canInput) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 400),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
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
                const Icon(Icons.cloud, size: 18, color: Color(0xFF6E5C00)),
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
          const SizedBox(height: 20),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              key: ValueKey(_questionIndex),
              mainAxisAlignment: MainAxisAlignment.center,
              children: _buildEquationRow(),
            ),
          ),
          const SizedBox(height: 20),
          GamePillButton(
            label: context.s.hintButton,
            icon: Icons.lightbulb,
            backgroundColor: AppColors.tertiaryContainer,
            textColor: AppColors.onTertiaryContainer,
            onPressed: (_finished || _checking) ? null : _showHint,
          ),
        ],
      ),
    );
  }

  List<Widget> _buildEquationRow() {
    final p = _problem;
    final widgets = <Widget>[_mathBox(0)];
    for (final token in p.leftOps) {
      widgets.add(_op(token));
    }
    widgets.add(_op('='));
    widgets.add(_mathBox(1));
    for (final token in p.rightOps) {
      widgets.add(_op(token));
    }
    return widgets;
  }

  Widget _mathBox(int index) {
    final active = _activeBox == index;
    return InkWell(
      onTap: () => _selectBox(index),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 56,
        height: 56,
        margin: const EdgeInsets.symmetric(horizontal: 2),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: active ? AppColors.primary : AppColors.outlineVariant,
            width: 4,
          ),
        ),
        child: Text(
          _values[index],
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }

  Widget _op(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: AppColors.onSurfaceVariant,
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
