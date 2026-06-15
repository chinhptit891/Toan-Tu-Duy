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

class _MatrixProblem {
  const _MatrixProblem({
    required this.grid,
    required this.emptyRow,
    required this.emptyCol,
    required this.answer,
    this.targetSum,
    this.highlightCenter = false,
  });

  final List<List<String>> grid;
  final int emptyRow;
  final int emptyCol;
  final String answer;
  final int? targetSum;
  final bool highlightCenter;

  int get size => grid.length;
}

const _kProblems = [
  // 1–5: Ma thuật 3×3, tổng hàng = 15
  _MatrixProblem(
    grid: [
      ['2', '7', '6'],
      ['9', '5', '1'],
      ['4', '3', '?'],
    ],
    emptyRow: 2,
    emptyCol: 2,
    answer: '8',
    targetSum: 15,
    highlightCenter: true,
  ),
  _MatrixProblem(
    grid: [
      ['?', '7', '6'],
      ['9', '5', '1'],
      ['4', '3', '8'],
    ],
    emptyRow: 0,
    emptyCol: 0,
    answer: '2',
    targetSum: 15,
    highlightCenter: true,
  ),
  _MatrixProblem(
    grid: [
      ['2', '7', '6'],
      ['?', '5', '1'],
      ['4', '3', '8'],
    ],
    emptyRow: 1,
    emptyCol: 0,
    answer: '9',
    targetSum: 15,
    highlightCenter: true,
  ),
  _MatrixProblem(
    grid: [
      ['2', '7', '6'],
      ['9', '5', '1'],
      ['4', '?', '8'],
    ],
    emptyRow: 2,
    emptyCol: 1,
    answer: '3',
    targetSum: 15,
    highlightCenter: true,
  ),
  _MatrixProblem(
    grid: [
      ['2', '7', '?'],
      ['9', '5', '1'],
      ['4', '3', '8'],
    ],
    emptyRow: 0,
    emptyCol: 2,
    answer: '6',
    targetSum: 15,
    highlightCenter: true,
  ),
  // 6–7: Ma trận 3×3 tổng hàng khác (khó hơn)
  _MatrixProblem(
    grid: [
      ['7', '8', '?'],
      ['3', '6', '11'],
      ['10', '4', '6'],
    ],
    emptyRow: 0,
    emptyCol: 2,
    answer: '5',
    targetSum: 20,
  ),
  _MatrixProblem(
    grid: [
      ['9', '?', '8'],
      ['5', '7', '12'],
      ['10', '6', '8'],
    ],
    emptyRow: 0,
    emptyCol: 1,
    answer: '7',
    targetSum: 24,
  ),
  // 8–10: Ma trận 4×4, tổng hàng = 34
  _MatrixProblem(
    grid: [
      ['16', '3', '2', '13'],
      ['5', '10', '11', '8'],
      ['9', '6', '7', '12'],
      ['4', '15', '14', '?'],
    ],
    emptyRow: 3,
    emptyCol: 3,
    answer: '1',
    targetSum: 34,
  ),
  _MatrixProblem(
    grid: [
      ['16', '3', '2', '13'],
      ['5', '10', '11', '8'],
      ['9', '6', '?', '12'],
      ['4', '15', '14', '1'],
    ],
    emptyRow: 2,
    emptyCol: 2,
    answer: '7',
    targetSum: 34,
  ),
  _MatrixProblem(
    grid: [
      ['?', '14', '15', '4'],
      ['10', '7', '6', '9'],
      ['11', '8', '5', '12'],
      ['13', '2', '3', '16'],
    ],
    emptyRow: 0,
    emptyCol: 0,
    answer: '1',
    targetSum: 34,
  ),
];

const _cellTextStyle = TextStyle(
  fontSize: 26,
  fontWeight: FontWeight.bold,
  color: AppColors.primary,
);

class Game6MatrixScreen extends StatefulWidget {
  const Game6MatrixScreen({super.key});

  @override
  State<Game6MatrixScreen> createState() => _Game6MatrixScreenState();
}

class _Game6MatrixScreenState extends State<Game6MatrixScreen> {
  static const _total = 10;
  static const _gameId = 6;

  int _questionIndex = 0;
  bool _checking = false;
  bool _finished = false;
  String _missingValue = '?';
  String _mascotMessage = '';
  int _mascotReveal = 0;

  _MatrixProblem get _problem => _kProblems[_questionIndex];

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
        SnackBar(content: Text(context.s.game6EnterMissing)),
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

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppAssets.bgGame6, fit: BoxFit.cover),
          ColoredBox(color: AppColors.background.withValues(alpha: 0.35)),
          SafeArea(
            child: Column(
              children: [
                GameToolbar(title: context.s.gameTitle(_gameId)),
                Expanded(
                  child: Stack(
                    children: [
                      SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 88),
                        child: _buildGameCard(canInput),
                      ),
                      InteractiveMascotGuide(
                        message: _mascotMessage.isEmpty
                            ? context.s.gameWelcome(_gameId)
                            : _mascotMessage,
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

  Widget _buildGameCard(bool canInput) {
    final p = _problem;
    final cardTitle = context.s.gameCardTitle(_gameId);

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
              color: AppColors.tertiary,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: AppColors.onBackground, width: 2),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.grid_on, size: 18, color: AppColors.onTertiary),
                const SizedBox(width: 6),
                Text(
                  context.s.questionProgress(_questionIndex + 1),
                  style: gameButtonTextStyle.copyWith(
                    fontSize: 18,
                    color: AppColors.onTertiary,
                  ),
                ),
              ],
            ),
          ),
          if (cardTitle.isNotEmpty) ...[
            const SizedBox(height: 14),
            Text(
              cardTitle,
              textAlign: TextAlign.center,
              style: AppTypography.headlineLgMobile.copyWith(
                color: AppColors.primary,
                fontSize: 22,
              ),
            ),
          ],
          const SizedBox(height: 6),
          Text(
            context.s.game6Rule(_questionIndex),
            textAlign: TextAlign.center,
            style: AppTypography.bodyMain.copyWith(color: AppColors.onSurfaceVariant),
          ),
          if (p.targetSum != null) ...[
            const SizedBox(height: 4),
            Text(
              context.s.game6TargetSum(p.targetSum!),
              style: AppTypography.labelBold.copyWith(color: AppColors.error),
            ),
          ],
          const SizedBox(height: 14),
          _buildProgressBars(),
          const SizedBox(height: 14),
          _buildGrid(),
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

  Widget _buildProgressBars() {
    return Row(
      children: List.generate(
        _total,
        (i) => Expanded(
          child: Container(
            height: 8,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              color: i <= _questionIndex
                  ? AppColors.primary
                  : AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGrid() {
    final p = _problem;

    return Container(
      key: ValueKey(_questionIndex),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.inverseSurface.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.onBackground, width: 4),
      ),
      child: Column(
        children: List.generate(p.size, (r) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(p.size, (c) {
              final token = p.grid[r][c];
              final isEmpty = token == '?';
              final isCenter =
                  p.highlightCenter && r == 1 && c == 1 && !isEmpty;

              return Padding(
                padding: const EdgeInsets.all(4),
                child: _buildCell(
                  isEmpty ? _missingValue : token,
                  isEmpty: isEmpty,
                  isCenter: isCenter,
                  fontSize: p.size == 4 ? 20.0 : 26.0,
                ),
              );
            }),
          );
        }),
      ),
    );
  }

  Widget _buildCell(
    String value, {
    required bool isEmpty,
    required bool isCenter,
    required double fontSize,
  }) {
    final cellSize = isEmpty ? 56.0 : 52.0;

    return Container(
      width: cellSize,
      height: cellSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isEmpty
            ? Colors.white
            : isCenter
                ? AppColors.secondaryContainer
                : AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isEmpty ? AppColors.primary : AppColors.onBackground,
          width: isEmpty ? 4 : 3,
        ),
        boxShadow: isEmpty
            ? [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.25),
                  blurRadius: 6,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
      child: isEmpty && value == '?'
          ? const Icon(Icons.question_mark, color: AppColors.outline, size: 28)
          : Text(
              value,
              style: _cellTextStyle.copyWith(fontSize: fontSize),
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
