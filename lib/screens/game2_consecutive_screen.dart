import 'package:flutter/material.dart';
import 'package:tuduynhi/l10n/app_strings.dart';
import 'package:tuduynhi/services/game_progress_service.dart';
import 'package:tuduynhi/theme/app_assets.dart';
import 'package:tuduynhi/theme/app_colors.dart';
import 'package:tuduynhi/theme/app_typography.dart';
import 'package:tuduynhi/widgets/game_complete_dialog.dart';
import 'package:tuduynhi/widgets/game_buttons.dart';
import 'package:tuduynhi/widgets/game_screen_scaffold.dart';

class _ConsecutiveProblem {
  const _ConsecutiveProblem({
    required this.product,
    required this.answer,
    required this.choices,
  });

  final int product;
  final List<int> answer;
  final List<int> choices;
}

const _kProblems = [
  _ConsecutiveProblem(
    product: 5040,
    answer: [7, 8, 9, 10],
    choices: [7, 8, 9, 10, 11, 12, 13],
  ),
  _ConsecutiveProblem(
    product: 7920,
    answer: [8, 9, 10, 11],
    choices: [7, 8, 9, 10, 11, 12, 13],
  ),
  _ConsecutiveProblem(
    product: 11880,
    answer: [9, 10, 11, 12],
    choices: [8, 9, 10, 11, 12, 13, 14],
  ),
  _ConsecutiveProblem(
    product: 17160,
    answer: [10, 11, 12, 13],
    choices: [9, 10, 11, 12, 13, 14, 15],
  ),
  _ConsecutiveProblem(
    product: 24024,
    answer: [11, 12, 13, 14],
    choices: [10, 11, 12, 13, 14, 15, 16],
  ),
  _ConsecutiveProblem(
    product: 32760,
    answer: [12, 13, 14, 15],
    choices: [11, 12, 13, 14, 15, 16, 17],
  ),
  _ConsecutiveProblem(
    product: 24,
    answer: [1, 2, 3, 4],
    choices: [1, 2, 3, 4, 5, 6, 7],
  ),
  _ConsecutiveProblem(
    product: 120,
    answer: [2, 3, 4, 5],
    choices: [1, 2, 3, 4, 5, 6, 7],
  ),
  _ConsecutiveProblem(
    product: 360,
    answer: [3, 4, 5, 6],
    choices: [2, 3, 4, 5, 6, 7, 8],
  ),
  _ConsecutiveProblem(
    product: 840,
    answer: [4, 5, 6, 7],
    choices: [3, 4, 5, 6, 7, 8, 9],
  ),
];

const _slotTextStyle = TextStyle(
  fontSize: 32,
  fontWeight: FontWeight.bold,
  color: AppColors.primary,
);

class Game2ConsecutiveScreen extends StatefulWidget {
  const Game2ConsecutiveScreen({super.key});

  @override
  State<Game2ConsecutiveScreen> createState() => _Game2ConsecutiveScreenState();
}

class _Game2ConsecutiveScreenState extends State<Game2ConsecutiveScreen> {
  static const _total = 10;
  static const _gameId = 2;

  int _questionIndex = 0;
  bool _checking = false;
  bool _finished = false;
  int _activeSlot = -1;
  final _zones = List<String?>.filled(4, null);
  String _mascotMessage = '';
  int _mascotReveal = 0;

  _ConsecutiveProblem get _problem => _kProblems[_questionIndex];

  void _resetZones() {
    _activeSlot = -1;
    for (var i = 0; i < _zones.length; i++) {
      _zones[i] = null;
    }
  }

  void _selectSlot(int index) {
    if (_finished || _checking) return;
    setState(() {
      if (_zones[index] != null) {
        _zones[index] = null;
        _activeSlot = -1;
      } else {
        _activeSlot = index;
      }
    });
  }

  void _pickNumber(int number) {
    if (_finished || _checking) return;

    final label = '$number';
    if (_zones.contains(label)) return;

    var target = _activeSlot;
    if (target < 0 || _zones[target] != null) {
      target = _zones.indexWhere((z) => z == null);
      if (target < 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.s.game2FullCells)),
        );
        return;
      }
    }

    setState(() {
      _zones[target] = label;
      _activeSlot = _zones.indexWhere((z) => z == null);
      if (_activeSlot < 0) _activeSlot = -1;
    });
  }

  void _showHint() {
    setState(() {
      _mascotMessage = context.s.gameHint(_gameId, _questionIndex);
      _mascotReveal++;
    });
  }

  bool _isCorrect() {
    final filled = _zones.whereType<String>().map(int.parse).toList();
    if (filled.length != 4) return false;
    filled.sort();
    final expected = List<int>.from(_problem.answer)..sort();
    return filled.toString() == expected.toString();
  }

  Future<void> _checkAnswer() async {
    if (_finished || _checking) return;

    if (_zones.any((z) => z == null)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.s.game2PickFour)),
      );
      return;
    }

    if (!_isCorrect()) {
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
      _resetZones();
      _mascotMessage = context.s.gameWelcome(_gameId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final canPlay = !_finished && !_checking;
    final mascotMessage = _mascotMessage.isEmpty
        ? context.s.gameWelcome(_gameId)
        : _mascotMessage;

    return GameScreenScaffold(
      title: context.s.gameTitle(_gameId),
      backgroundAsset: AppAssets.bgGame2,
      mascotMessage: mascotMessage,
      mascotRevealTrigger: _mascotReveal,
      scrollable: true,
      contentPadding: const EdgeInsets.fromLTRB(20, 8, 20, 88),
      bottomBar: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: GameColoredButton(
          label: _checking
              ? '...'
              : (_finished ? context.s.dialogBackToMap : context.s.checkButtonTitle),
          fontSize: 18,
          backgroundColor: AppColors.primaryContainer,
          borderColor: AppColors.onPrimaryContainer,
          textColor: AppColors.onPrimaryContainer,
          onPressed: _checking
              ? null
              : (_finished
                  ? () => onGameFinishedAction(context: context)
                  : _checkAnswer),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildObjective(),
          const SizedBox(height: 12),
          Row(
            children: List.generate(4, (i) => Expanded(child: _buildSlot(i))),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            alignment: WrapAlignment.center,
            children: _problem.choices.map(_buildNumberButton).toList(),
          ),
          const SizedBox(height: 12),
          GamePillButton(
            label: context.s.hintButton,
            icon: Icons.lightbulb,
            backgroundColor: AppColors.tertiaryContainer,
            textColor: AppColors.onTertiaryContainer,
            onPressed: canPlay ? _showHint : null,
          ),
        ],
      ),
    );
  }

  Widget _buildObjective() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.onSurfaceVariant, width: 4),
      ),
      child: Column(
        children: [
          Text(
            context.s.questionProgress(_questionIndex + 1),
            style: AppTypography.headlineLgMobile.copyWith(color: AppColors.primary),
          ),
          const SizedBox(height: 4),
          Text(
            context.s.game2CardLabel,
            style: AppTypography.bodyLarge,
            textAlign: TextAlign.center,
          ),
          Text(
            '${_problem.product}',
            style: AppTypography.displayHero.copyWith(
              fontSize: 36,
              color: AppColors.error,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSlot(int index) {
    final active = _activeSlot == index;
    final value = _zones[index];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Material(
        color: active
            ? Colors.white.withValues(alpha: 0.9)
            : AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: canPlay ? () => _selectSlot(index) : null,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            height: 76,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: active ? AppColors.primary : AppColors.onSurfaceVariant,
                width: active ? 4 : 3,
              ),
            ),
            child: value != null
                ? Text(value, style: _slotTextStyle)
                : const Icon(Icons.add, color: AppColors.outline, size: 28),
          ),
        ),
      ),
    );
  }

  bool get canPlay => !_finished && !_checking;

  Widget _buildNumberButton(int number) {
    final label = '$number';
    final used = _zones.contains(label);

    return Opacity(
      opacity: used ? 0.35 : 1,
      child: Material(
        color: const Color(0xFF8B5A2B),
        elevation: used ? 0 : 3,
        shadowColor: Colors.black26,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: (canPlay && !used) ? () => _pickNumber(number) : null,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: 64,
            height: 68,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.onSecondaryFixedVariant, width: 3),
            ),
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
