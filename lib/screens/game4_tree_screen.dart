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

class _TreeProblem {
  const _TreeProblem({required this.solution});

  /// Mỗi chuỗi là một hàng: 'T' = có cây, '.' = ô trống.
  final List<String> solution;

  int get size => solution.length;

  List<int> get rowTargets =>
      solution.map((r) => r.split('').where((c) => c == 'T').length).toList();

  List<int> get colTargets => List.generate(size, (c) {
        var sum = 0;
        for (var r = 0; r < size; r++) {
          if (solution[r][c] == 'T') sum++;
        }
        return sum;
      });

  int get totalTrees =>
      rowTargets.fold(0, (a, b) => a + b);
}

const _kProblems = [
  _TreeProblem(solution: ['T.T', '.T.', 'T.T']),
  _TreeProblem(solution: ['.T.', 'TTT', '.T.']),
  _TreeProblem(solution: ['TT.', '.TT', 'T.T']),
  _TreeProblem(solution: ['T..T', '.TT.', '.TT.', 'T..T']),
  _TreeProblem(solution: ['T.T.', '.T.T', 'T.T.', '.T.T']),
  _TreeProblem(solution: ['.TT.', 'T..T', 'T..T', '.TT.']),
  _TreeProblem(solution: ['TTTT', 'T..T', 'T..T', 'TTTT']),
  _TreeProblem(solution: ['TT..', 'TT..', '..TT', '..TT']),
  _TreeProblem(solution: ['T...', '.T..', '..T.', '...T']),
  _TreeProblem(solution: ['...T', '..T.', '.T..', 'T...']),
];

class Game4TreeScreen extends StatefulWidget {
  const Game4TreeScreen({super.key});

  @override
  State<Game4TreeScreen> createState() => _Game4TreeScreenState();
}

class _Game4TreeScreenState extends State<Game4TreeScreen> {
  static const _total = 10;
  static const _gameId = 4;

  int _questionIndex = 0;
  bool _checking = false;
  bool _finished = false;
  late List<List<bool>> _grid;
  String _mascotMessage = '';
  int _mascotReveal = 0;

  _TreeProblem get _problem => _kProblems[_questionIndex];

  @override
  void initState() {
    super.initState();
    _resetGrid();
  }

  void _resetGrid() {
    final n = _problem.size;
    _grid = List.generate(n, (_) => List.filled(n, false));
  }

  int _rowSum(int r) => _grid[r].where((c) => c).length;

  int _colSum(int c) {
    var sum = 0;
    for (var r = 0; r < _problem.size; r++) {
      if (_grid[r][c]) sum++;
    }
    return sum;
  }

  int get _plantedTotal {
    var sum = 0;
    for (final row in _grid) {
      sum += row.where((c) => c).length;
    }
    return sum;
  }

  void _toggleCell(int r, int c) {
    if (_finished || _checking) return;
    setState(() => _grid[r][c] = !_grid[r][c]);
  }

  void _showHint() {
    setState(() {
      _mascotMessage = context.s.gameHint(_gameId, _questionIndex);
      _mascotReveal++;
    });
  }

  Future<void> _checkAnswer() async {
    if (_finished || _checking) return;

    final p = _problem;
    var ok = true;
    for (var i = 0; i < p.size; i++) {
      if (_rowSum(i) != p.rowTargets[i] || _colSum(i) != p.colTargets[i]) {
        ok = false;
        break;
      }
    }

    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.s.game4WrongGarden)),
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
              ? context.s.game4GardenDone
              : context.s.game4NextGarden,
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
      _resetGrid();
      _mascotMessage = context.s.gameWelcome(_gameId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final canPlay = !_finished && !_checking;
    final progress = context.s.questionProgress(_questionIndex + 1);
    final cardTitle = context.s.gameCardTitle(_gameId);
    final mascotMessage = _mascotMessage.isEmpty
        ? context.s.gameWelcome(_gameId)
        : _mascotMessage;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppAssets.bgGame4, fit: BoxFit.cover),
          SafeArea(
            child: Column(
              children: [
                GameToolbar(title: context.s.gameTitle(_gameId)),
                Expanded(
                  child: Stack(
                    children: [
                      SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
                        child: _buildGameCard(progress, cardTitle, canPlay),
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
                _buildBottomBar(canPlay),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGameCard(String progress, String cardTitle, bool canPlay) {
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
              color: AppColors.secondaryContainer,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: AppColors.onSecondaryFixedVariant, width: 3),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.park, size: 18, color: Color(0xFF6E5C00)),
                const SizedBox(width: 6),
                Text(progress, style: gameButtonTextStyle.copyWith(fontSize: 18)),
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
                fontSize: 20,
              ),
            ),
          ],
          const SizedBox(height: 6),
          Text(
            context.s.game4Instructions,
            textAlign: TextAlign.center,
            style: AppTypography.bodyMain.copyWith(color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: 18),
          _buildGrid(canPlay),
          const SizedBox(height: 14),
          Text(
            context.s.game4PlantedCount(_plantedTotal),
            style: AppTypography.labelBold.copyWith(color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: 14),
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

  Widget _buildGrid(bool canPlay) {
    final p = _problem;
    final n = p.size;
    final cellSize = n <= 3 ? 60.0 : 52.0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var r = 0; r < n; r++)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var c = 0; c < n; c++)
                _buildCell(r, c, cellSize, canPlay),
              const SizedBox(width: 6),
              _targetBadge(_rowSum(r), p.rowTargets[r], cellSize),
            ],
          ),
        const SizedBox(height: 6),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var c = 0; c < n; c++)
              _targetBadge(_colSum(c), p.colTargets[c], cellSize),
            SizedBox(width: cellSize + 12),
          ],
        ),
      ],
    );
  }

  Widget _buildCell(int r, int c, double size, bool canPlay) {
    final planted = _grid[r][c];
    return Padding(
      padding: const EdgeInsets.all(3),
      child: Material(
        color: planted ? AppColors.primaryContainer : const Color(0xFFE9F5E1),
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: canPlay ? () => _toggleCell(r, c) : null,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: size,
            height: size,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.onSecondaryFixedVariant,
                width: 3,
              ),
            ),
            child: planted
                ? Icon(Icons.park, size: size * 0.55, color: AppColors.onPrimaryContainer)
                : null,
          ),
        ),
      ),
    );
  }

  Widget _targetBadge(int current, int target, double size) {
    final done = current == target;
    return Padding(
      padding: const EdgeInsets.all(3),
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: done ? AppColors.primary : AppColors.surfaceContainerHigh,
          shape: BoxShape.circle,
          border: Border.all(
            color: done ? AppColors.primary : AppColors.outline,
            width: 2,
          ),
        ),
        child: Text(
          '$target',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: done ? AppColors.onPrimary : AppColors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }

  Widget _buildBottomBar(bool canPlay) {
    final checkLabel = _checking
        ? '...'
        : (_finished ? context.s.dialogBackToMap : context.s.checkButtonTitle);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      child: GameColoredButton(
        label: checkLabel,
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
    );
  }
}
