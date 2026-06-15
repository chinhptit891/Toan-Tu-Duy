import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tuduynhi/theme/app_colors.dart';

/// Tiến độ: 7 game × 10 câu = 70 câu.
/// Mỗi câu đúng ≈ 100/70 % (~1.4%). Hoàn thành 1 game (10/10) → 1 danh hiệu.
class GameProgressService extends ChangeNotifier {
  GameProgressService._();
  static final GameProgressService instance = GameProgressService._();

  static const gameCount = 7;
  static const questionsPerGame = 10;
  static const totalQuestions = gameCount * questionsPerGame;
  static const percentPerQuestion = 100 / totalQuestions;

  static const _storageKey = 'game_progress_v1';

  final List<int> _completedPerGame = List.filled(gameCount, 0);
  bool _loaded = false;
  SharedPreferences? _prefs;
  Future<void>? _loadFuture;

  bool get isLoaded => _loaded;

  List<int> get completedPerGame => List.unmodifiable(_completedPerGame);

  int get totalCompleted =>
      _completedPerGame.fold(0, (sum, n) => sum + n);

  int get completionPercent =>
      ((totalCompleted / totalQuestions) * 100).round().clamp(0, 100);

  int get unlockedTitleCount =>
      _completedPerGame.where((n) => n >= questionsPerGame).length;

  bool isGameComplete(int gameId) =>
      _completedPerGame[gameId - 1] >= questionsPerGame;

  Future<void> ensureLoaded() async {
    if (_loaded) return;
    _loadFuture ??= _load();
    await _loadFuture;
  }

  Future<void> _load() async {
    _prefs = await SharedPreferences.getInstance();
    for (var i = 0; i < gameCount; i++) {
      _completedPerGame[i] =
          _prefs!.getInt('$_storageKey.game${i + 1}') ?? 0;
    }
    _loaded = true;
    notifyListeners();
  }

  Future<void> recordCorrect({required int gameId}) async {
    await ensureLoaded();
    if (gameId < 1 || gameId > gameCount) return;
    final idx = gameId - 1;
    if (_completedPerGame[idx] >= questionsPerGame) return;

    _completedPerGame[idx]++;
    final prefs = _prefs ?? await SharedPreferences.getInstance();
    _prefs = prefs;
    await prefs.setInt('$_storageKey.game$gameId', _completedPerGame[idx]);
    notifyListeners();
  }
}

class GameAchievement {
  const GameAchievement({
    required this.gameId,
    required this.title,
    required this.description,
    required this.icon,
    required this.iconBg,
    required this.iconFg,
  });

  final int gameId;
  final String title;
  final String description;
  final IconData icon;
  final Color iconBg;
  final Color iconFg;
}

const kGameAchievements = [
  GameAchievement(
    gameId: 1,
    title: 'Nhà Điền Số',
    description: 'Hoàn thành 10 câu Điền số giống nhau',
    icon: Icons.cloud,
    iconBg: AppColors.secondaryFixed,
    iconFg: AppColors.onSecondaryContainer,
  ),
  GameAchievement(
    gameId: 2,
    title: 'Thợ Săn Số Liên Tiếp',
    description: 'Hoàn thành 10 câu Tìm số liên tiếp',
    icon: Icons.forest,
    iconBg: AppColors.primaryContainer,
    iconFg: AppColors.onPrimaryContainer,
  ),
  GameAchievement(
    gameId: 3,
    title: 'Kiến Trúc Sư Kim Tự Tháp',
    description: 'Hoàn thành 10 câu Kim tự tháp số',
    icon: Icons.landscape,
    iconBg: AppColors.tertiaryContainer,
    iconFg: AppColors.onTertiaryContainer,
  ),
  GameAchievement(
    gameId: 4,
    title: 'Nhà Vườn Thông Minh',
    description: 'Hoàn thành 10 khu vườn Trồng cây',
    icon: Icons.park,
    iconBg: AppColors.secondaryContainer,
    iconFg: AppColors.onSecondaryContainer,
  ),
  GameAchievement(
    gameId: 5,
    title: 'Hiệp Sĩ Logic',
    description: 'Hoàn thành 10 câu Tư duy tổng hợp',
    icon: Icons.castle,
    iconBg: AppColors.primaryContainer,
    iconFg: AppColors.primary,
  ),
  GameAchievement(
    gameId: 6,
    title: 'Bậc Thầy Ma Trận',
    description: 'Hoàn thành 10 ma trận số',
    icon: Icons.grid_on,
    iconBg: AppColors.tertiary,
    iconFg: AppColors.onTertiary,
  ),
  GameAchievement(
    gameId: 7,
    title: 'Thiên Tài Tính Nhẩm',
    description: 'Hoàn thành 10 mẹo tính nhẩm',
    icon: Icons.rocket_launch,
    iconBg: AppColors.secondaryFixed,
    iconFg: AppColors.secondary,
  ),
];
