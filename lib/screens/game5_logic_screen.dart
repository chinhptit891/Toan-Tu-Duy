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

/// Mỗi token: '?0'/'?1' = ô trống, số hoặc '+','-','×','÷','='
class _LogicProblem {
  const _LogicProblem({
    required this.rows,
    required this.answers,
    required this.choices,
    this.triangleSlots = const {1},
  });

  final List<List<String>> rows;
  final List<String> answers;
  final List<String> choices;
  final Set<int> triangleSlots;
}

const _kProblems = [
  _LogicProblem(
    rows: [
      ['?0', '+', '5', '=', '12'],
      ['7', '-', '?1', '=', '4'],
    ],
    answers: ['7', '3'],
    choices: ['7', '3', '6'],
  ),
  _LogicProblem(
    rows: [
      ['?0', '+', '4', '=', '10'],
      ['9', '-', '?1', '=', '5'],
    ],
    answers: ['6', '4'],
    choices: ['6', '4', '8'],
  ),
  _LogicProblem(
    rows: [
      ['3', '+', '?0', '=', '9'],
      ['?1', '-', '2', '=', '5'],
    ],
    answers: ['6', '7'],
    choices: ['6', '7', '5'],
    triangleSlots: {0},
  ),
  _LogicProblem(
    rows: [
      ['?0', '+', '2', '=', '8'],
      ['10', '-', '?1', '=', '4'],
    ],
    answers: ['6', '6'],
    choices: ['6', '5', '7'],
  ),
  _LogicProblem(
    rows: [
      ['?0', '+', '3', '=', '11'],
      ['9', '-', '?1', '=', '5'],
    ],
    answers: ['8', '4'],
    choices: ['8', '4', '7'],
  ),
  _LogicProblem(
    rows: [
      ['5', '+', '?0', '=', '12'],
      ['?1', '-', '4', '=', '6'],
    ],
    answers: ['7', '10'],
    choices: ['7', '10', '8'],
    triangleSlots: {0},
  ),
  _LogicProblem(
    rows: [
      ['?0', '+', '6', '=', '14'],
      ['12', '-', '?1', '=', '5'],
    ],
    answers: ['8', '7'],
    choices: ['8', '7', '9'],
  ),
  _LogicProblem(
    rows: [
      ['2', '×', '?0', '=', '10'],
      ['?1', '+', '3', '=', '8'],
    ],
    answers: ['5', '5'],
    choices: ['5', '4', '6'],
    triangleSlots: {0},
  ),
  _LogicProblem(
    rows: [
      ['?0', '+', '7', '=', '16'],
      ['15', '-', '?1', '=', '6'],
    ],
    answers: ['9', '9'],
    choices: ['9', '8', '10'],
  ),
  _LogicProblem(
    rows: [
      ['?0', '+', '8', '=', '15'],
      ['12', '-', '?1', '=', '4'],
    ],
    answers: ['7', '8'],
    choices: ['7', '8', '6'],
  ),
];

const _valueTextStyle = TextStyle(
  fontSize: 24,
  fontWeight: FontWeight.bold,
  color: AppColors.primary,
);

const _cellSize = 52.0;
const _opCellWidth = 26.0;

class Game5LogicScreen extends StatefulWidget {
  const Game5LogicScreen({super.key});

  @override
  State<Game5LogicScreen> createState() => _Game5LogicScreenState();
}

class _Game5LogicScreenState extends State<Game5LogicScreen> {
  static const _total = 10;
  static const _gameId = 5;

  int _questionIndex = 0;
  bool _checking = false;
  bool _finished = false;
  int _activeSlot = -1;
  late List<String?> _slots;
  String _mascotMessage = '';
  int _mascotReveal = 0;

  _LogicProblem get _problem => _kProblems[_questionIndex];

  @override
  void initState() {
    super.initState();
    _resetSlots();
  }

  void _resetSlots() {
    _activeSlot = -1;
    _slots = List<String?>.filled(_problem.answers.length, null);
  }

  int? _slotIndexFromToken(String token) {
    if (!token.startsWith('?')) return null;
    return int.parse(token.substring(1));
  }

  void _selectSlot(int index) {
    if (_finished || _checking) return;
    setState(() {
      if (_slots[index] != null) {
        _slots[index] = null;
        _activeSlot = -1;
      } else {
        _activeSlot = index;
      }
    });
  }

  void _pickNumber(String value) {
    if (_finished || _checking) return;

    var target = _activeSlot;
    if (target < 0 || _slots[target] != null) {
      target = _slots.indexWhere((s) => s == null);
      if (target < 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.s.game5FullCells)),
        );
        return;
      }
    }

    setState(() {
      _slots[target] = value;
      final next = _slots.indexWhere((s) => s == null);
      _activeSlot = next >= 0 ? next : -1;
    });
  }

  void _showHint() {
    setState(() {
      _mascotMessage = context.s.gameHint(_gameId, _questionIndex);
      _mascotReveal++;
    });
  }

  bool _isCorrect() {
    for (var i = 0; i < _problem.answers.length; i++) {
      if (_slots[i] != _problem.answers[i]) return false;
    }
    return true;
  }

  Future<void> _checkAnswer() async {
    if (_finished || _checking) return;

    if (_slots.any((s) => s == null)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.s.game5FillAll)),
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
      _resetSlots();
      _mascotMessage = context.s.gameWelcome(_gameId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final canPlay = !_finished && !_checking;
    final progress = (_questionIndex + 1) / _total;
    final mascotMessage = _mascotMessage.isEmpty
        ? context.s.gameWelcome(_gameId)
        : _mascotMessage;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppAssets.bgGame5, fit: BoxFit.cover),
          ColoredBox(color: AppColors.background.withValues(alpha: 0.35)),
          SafeArea(
            child: Column(
              children: [
                GameToolbar(title: context.s.gameTitle(_gameId)),
                Expanded(
                  child: Stack(
                    children: [
                      SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
                        child: _buildGameCard(progress, canPlay),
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

  Widget _buildGameCard(double progress, bool canPlay) {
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
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: AppColors.onSurfaceVariant, width: 3),
            ),
            child: Text(
              context.s.game5LevelBadge,
              style: AppTypography.labelBold.copyWith(color: AppColors.onPrimary),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.workspace_premium, color: AppColors.secondary, size: 24),
              const SizedBox(width: 8),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: CandyStripeProgress(value: progress, height: 20),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                context.s.questionProgress(_questionIndex + 1),
                style: AppTypography.labelBold.copyWith(color: AppColors.onSurface),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildEquationBoard(canPlay),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: _problem.choices.map((n) => _buildGem(n, canPlay)).toList(),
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

  Widget _buildEquationBoard(bool canPlay) {
    return Container(
      key: ValueKey(_questionIndex),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.primaryContainer.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.onSurfaceVariant, width: 4),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < _problem.rows.length; i++) ...[
            if (i > 0) ...[
              const SizedBox(height: 10),
              Divider(
                height: 1,
                thickness: 2,
                color: AppColors.onPrimaryContainer.withValues(alpha: 0.25),
                indent: 8,
                endIndent: 8,
              ),
              const SizedBox(height: 10),
            ],
            _buildEquationRow(_problem.rows[i], canPlay),
          ],
        ],
      ),
    );
  }

  Widget _buildEquationRow(List<String> tokens, bool canPlay) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: tokens.map((t) => _equationCell(t, canPlay)).toList(),
    );
  }

  Widget _equationCell(String token, bool canPlay) {
    final isOp = token == '=' || token == '+' || token == '-' || token == '×' || token == '÷';
    return SizedBox(
      width: isOp ? _opCellWidth : _cellSize,
      height: _cellSize,
      child: Center(child: _buildToken(token, canPlay)),
    );
  }

  _SlotShape _shapeForSlot(int index) {
    if (_problem.triangleSlots.contains(index)) return _SlotShape.triangle;
    if (index == 0) return _SlotShape.circle;
    return _SlotShape.square;
  }

  Widget _buildToken(String token, bool canPlay) {
    if (token == '=' || token == '+' || token == '-' || token == '×' || token == '÷') {
      return _op(token);
    }

    final slotIndex = _slotIndexFromToken(token);
    if (slotIndex != null) {
      return _buildSlot(slotIndex, canPlay);
    }

    final isResult = _isResultToken(token);
    return _fixedBox(token, highlight: isResult);
  }

  bool _isResultToken(String token) {
    for (final row in _problem.rows) {
      final eqIndex = row.indexOf('=');
      if (eqIndex >= 0 && eqIndex + 1 < row.length && row[eqIndex + 1] == token) {
        return true;
      }
    }
    return false;
  }

  Widget _buildSlot(int index, bool canPlay) {
    final value = _slots[index];
    final active = _activeSlot == index;
    final shape = _shapeForSlot(index);
    final fill = active ? Colors.white : AppColors.surface;
    final border = active ? AppColors.primary : AppColors.outline;

    final content = value == null
        ? Icon(
            Icons.help_outline,
            color: active ? AppColors.primary : AppColors.outline,
            size: 22,
          )
        : Text(value, style: _valueTextStyle);

    final size = _cellSize - 4;

    Widget cell = switch (shape) {
      _SlotShape.circle => Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: fill,
            border: Border.all(color: border, width: 3),
            boxShadow: _emptyGlow(value == null && !active),
          ),
          child: content,
        ),
      _SlotShape.square => Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: border, width: 3),
            boxShadow: _emptyGlow(value == null && !active),
          ),
          child: content,
        ),
      _SlotShape.triangle => CustomPaint(
          painter: _TriangleShapePainter(
            fillColor: fill,
            borderColor: border,
            borderWidth: 3,
          ),
          child: SizedBox(
            width: size,
            height: size,
            child: Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Center(child: content),
            ),
          ),
        ),
    };

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: canPlay ? () => _selectSlot(index) : null,
        customBorder: shape == _SlotShape.circle
            ? const CircleBorder()
            : RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: cell,
      ),
    );
  }

  List<BoxShadow>? _emptyGlow(bool show) {
    if (!show) return null;
    return [
      BoxShadow(
        color: AppColors.secondaryContainer.withValues(alpha: 0.4),
        blurRadius: 6,
        spreadRadius: 1,
      ),
    ];
  }

  Widget _fixedBox(String value, {bool highlight = false}) {
    return Container(
      width: _cellSize - 4,
      height: _cellSize - 4,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: highlight ? AppColors.secondaryContainer : AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: highlight ? AppColors.onSecondaryContainer : AppColors.outline,
          width: 3,
        ),
      ),
      child: Text(
        value,
        style: _valueTextStyle.copyWith(
          color: highlight ? AppColors.onSecondaryContainer : AppColors.primary,
        ),
      ),
    );
  }

  Widget _op(String op) => Text(
        op,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: AppColors.onPrimaryContainer,
        ),
      );

  Widget _buildGem(String value, bool canPlay) {
    final colors = [
      (AppColors.tertiaryContainer, AppColors.onTertiaryContainer, false),
      (AppColors.primaryContainer, AppColors.onPrimaryContainer, true),
      (AppColors.secondaryContainer, AppColors.onSecondaryContainer, false),
    ];
    final idx = _problem.choices.indexOf(value) % colors.length;
    final (bg, fg, round) = colors[idx];

    return Material(
      color: bg,
      elevation: 3,
      shadowColor: Colors.black26,
      shape: round
          ? const CircleBorder(
              side: BorderSide(color: AppColors.onSurfaceVariant, width: 3),
            )
          : RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: AppColors.onSurfaceVariant, width: 3),
            ),
      child: InkWell(
        onTap: canPlay ? () => _pickNumber(value) : null,
        customBorder: round ? const CircleBorder() : RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: SizedBox(
          width: 64,
          height: 64,
          child: Center(
            child: Text(
              value,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: fg),
            ),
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

enum _SlotShape { circle, square, triangle }

/// Vẽ tam giác bằng CustomPaint — không dùng ClipPath + border hộp chữ nhật.
class _TriangleShapePainter extends CustomPainter {
  const _TriangleShapePainter({
    required this.fillColor,
    required this.borderColor,
    this.borderWidth = 3,
  });

  final Color fillColor;
  final Color borderColor;
  final double borderWidth;

  Path _path(Size size) {
    const inset = 2.0;
    return Path()
      ..moveTo(size.width / 2, inset)
      ..lineTo(size.width - inset, size.height - inset)
      ..lineTo(inset, size.height - inset)
      ..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final path = _path(size);
    canvas.drawPath(path, Paint()..color = fillColor);
    canvas.drawPath(
      path,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = borderWidth
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant _TriangleShapePainter old) =>
      fillColor != old.fillColor || borderColor != old.borderColor;
}
