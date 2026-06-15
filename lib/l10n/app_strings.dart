import 'package:flutter/material.dart';
import 'package:tuduynhi/l10n/app_strings_data.dart';

/// Bản dịch vi/en — truy cập qua [AppStrings.of] hoặc [AppStringsScope.of].
class AppStrings {
  const AppStrings._(this._data);

  final AppStringsData _data;

  factory AppStrings.of(Locale locale) {
    return locale.languageCode == 'en' ? AppStrings.en : AppStrings.vi;
  }

  static final vi = AppStrings._(AppStringsData.vi);
  static final en = AppStrings._(AppStringsData.en);

  // --- App / shell ---
  String get appTitle => _data.appTitle;
  String get toolbarTitle => _data.toolbarTitle;
  String get tabMap => _data.tabMap;
  String get tabTrophy => _data.tabTrophy;

  // --- Language ---
  String get languageTitle => _data.languageTitle;
  String get languageSubtitle => _data.languageSubtitle;
  String get languageBubble => _data.languageBubble;
  String get languageVietnamese => _data.languageVietnamese;
  String get languageEnglish => _data.languageEnglish;
  String get next => _data.next;

  // --- Onboarding ---
  String get onboardingTitle => _data.onboardingTitle;
  String get onboardingBody => _data.onboardingBody;
  String get getStarted => _data.getStarted;

  // --- Map ---
  String get mapWelcome => _data.mapWelcome;
  String get mapNowBadge => _data.mapNowBadge;
  List<String> get mapLevelLabels => _data.mapLevelLabels;

  // --- Trophy ---
  String get trophyAvatarName => _data.trophyAvatarName;
  String get trophyProgressPill => _data.trophyProgressPill;
  String get trophyCompletionLabel => _data.trophyCompletionLabel;
  String trophyProgressDetail(int done, int total, String perQ) =>
      _data.trophyProgressDetail(done, total, perQ);
  String get trophyAchievementsTitle => _data.trophyAchievementsTitle;
  String get trophyAchievementsHint => _data.trophyAchievementsHint;
  String trophyLockedAchievement(int done, String desc) =>
      _data.trophyLockedAchievement(done, desc);

  // --- Game common ---
  String get hintButton => _data.hintButton;
  String get deleteButton => _data.deleteButton;
  String get checkButton => _data.checkButton;
  String get checkButtonTitle => _data.checkButtonTitle;
  String get doneButton => _data.doneButton;
  String get dialogCompleteTitle => _data.dialogCompleteTitle;
  String get dialogBackToMap => _data.dialogBackToMap;
  String get snackWrong => _data.snackWrong;
  String get snackCorrect => _data.snackCorrect;
  String get snackAllDone => _data.snackAllDone;
  String questionProgress(int n) => _data.questionProgress(n);
  String badgeProgress(int n) => _data.badgeProgress(n);

  // --- Per game ---
  String gameTitle(int id) => _data.gameTitles[id - 1];
  String gameWelcome(int id) => _data.gameWelcomes[id - 1];
  String gameHint(int id, int index) => _data.gameHints[id - 1][index];
  String gameCompleteDialog(int id) => _data.gameCompleteDialogs[id - 1];
  String gameCardTitle(int id) => _data.gameCardTitles[id - 1];
  String? gameCardSubtitle(int id) => _data.gameCardSubtitles[id - 1];

  // Game-specific extras
  String get game1SelectCell => _data.game1SelectCell;
  String get game2PickFour => _data.game2PickFour;
  String get game2FullCells => _data.game2FullCells;
  String get game2CardLabel => _data.game2CardLabel;
  String get game3EnterMissing => _data.game3EnterMissing;
  String get game4WrongGarden => _data.game4WrongGarden;
  String get game4GardenDone => _data.game4GardenDone;
  String get game4NextGarden => _data.game4NextGarden;
  String get game4Planted => _data.game4Planted;
  String get game4Instructions => _data.game4Instructions;
  String game4PlantedCount(int n) => _data.game4PlantedCount(n);
  String get game5FillAll => _data.game5FillAll;
  String get game5FullCells => _data.game5FullCells;
  String get game5LevelBadge => _data.game5LevelBadge;
  String get game6EnterMissing => _data.game6EnterMissing;
  String game6TargetSum(int n) => _data.game6TargetSum(n);
  String game6Rule(int index) => _data.game6Rules[index];
  String get game7EnterAnswer => _data.game7EnterAnswer;
  String get game7WrongHint => _data.game7WrongHint;
  String get game7AllDone => _data.game7AllDone;
  String get game7TopicBadge => _data.game7TopicBadge;

  // --- Achievements ---
  String achievementTitle(int gameId) => _data.achievementTitles[gameId - 1];
  String achievementDesc(int gameId) => _data.achievementDescs[gameId - 1];
}

class AppStringsScope extends InheritedWidget {
  const AppStringsScope({
    super.key,
    required this.strings,
    required super.child,
  });

  final AppStrings strings;

  static AppStrings of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStringsScope>();
    return scope?.strings ?? AppStrings.vi;
  }

  @override
  bool updateShouldNotify(AppStringsScope oldWidget) =>
      strings != oldWidget.strings;
}

extension AppStringsContext on BuildContext {
  AppStrings get s => AppStringsScope.of(this);
}
