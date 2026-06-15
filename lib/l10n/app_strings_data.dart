/// Dữ liệu vi/en cho [AppStrings].
class AppStringsData {
  const AppStringsData({
    required this.appTitle,
    required this.toolbarTitle,
    required this.tabMap,
    required this.tabTrophy,
    required this.languageTitle,
    required this.languageSubtitle,
    required this.languageBubble,
    required this.languageVietnamese,
    required this.languageEnglish,
    required this.next,
    required this.onboardingTitle,
    required this.onboardingBody,
    required this.getStarted,
    required this.mapWelcome,
    required this.mapNowBadge,
    required this.mapLevelLabels,
    required this.trophyAvatarName,
    required this.trophyProgressPill,
    required this.trophyCompletionLabel,
    required this.trophyAchievementsTitle,
    required this.trophyAchievementsHint,
    required this.hintButton,
    required this.deleteButton,
    required this.checkButton,
    required this.checkButtonTitle,
    required this.doneButton,
    required this.dialogCompleteTitle,
    required this.dialogBackToMap,
    required this.snackWrong,
    required this.snackCorrect,
    required this.snackAllDone,
    required this.gameTitles,
    required this.gameWelcomes,
    required this.gameHints,
    required this.gameCompleteDialogs,
    required this.gameCardTitles,
    required this.gameCardSubtitles,
    required this.game1SelectCell,
    required this.game2PickFour,
    required this.game2FullCells,
    required this.game2CardLabel,
    required this.game3EnterMissing,
    required this.game4WrongGarden,
    required this.game4GardenDone,
    required this.game4NextGarden,
    required this.game4Planted,
    required this.game4Instructions,
    required this.game5FillAll,
    required this.game5FullCells,
    required this.game5LevelBadge,
    required this.game6EnterMissing,
    required this.game6Rules,
    required this.game7EnterAnswer,
    required this.game7WrongHint,
    required this.game7AllDone,
    required this.game7TopicBadge,
    required this.achievementTitles,
    required this.achievementDescs,
    required this.trophyProgressDetailFn,
    required this.trophyLockedAchievementFn,
    required this.questionProgressFn,
    required this.badgeProgressFn,
    required this.game4PlantedCountFn,
    required this.game6TargetSumFn,
  });

  final String appTitle;
  final String toolbarTitle;
  final String tabMap;
  final String tabTrophy;
  final String languageTitle;
  final String languageSubtitle;
  final String languageBubble;
  final String languageVietnamese;
  final String languageEnglish;
  final String next;
  final String onboardingTitle;
  final String onboardingBody;
  final String getStarted;
  final String mapWelcome;
  final String mapNowBadge;
  final List<String> mapLevelLabels;
  final String trophyAvatarName;
  final String trophyProgressPill;
  final String trophyCompletionLabel;
  final String trophyAchievementsTitle;
  final String trophyAchievementsHint;
  final String hintButton;
  final String deleteButton;
  final String checkButton;
  final String checkButtonTitle;
  final String doneButton;
  final String dialogCompleteTitle;
  final String dialogBackToMap;
  final String snackWrong;
  final String snackCorrect;
  final String snackAllDone;
  final List<String> gameTitles;
  final List<String> gameWelcomes;
  final List<List<String>> gameHints;
  final List<String> gameCompleteDialogs;
  final List<String> gameCardTitles;
  final List<String?> gameCardSubtitles;
  final String game1SelectCell;
  final String game2PickFour;
  final String game2FullCells;
  final String game2CardLabel;
  final String game3EnterMissing;
  final String game4WrongGarden;
  final String game4GardenDone;
  final String game4NextGarden;
  final String game4Planted;
  final String game4Instructions;
  final String game5FillAll;
  final String game5FullCells;
  final String game5LevelBadge;
  final String game6EnterMissing;
  final List<String> game6Rules;
  final String game7EnterAnswer;
  final String game7WrongHint;
  final String game7AllDone;
  final String game7TopicBadge;
  final List<String> achievementTitles;
  final List<String> achievementDescs;
  final String Function(int done, int total, String perQ) trophyProgressDetailFn;
  final String Function(int done, String desc) trophyLockedAchievementFn;
  final String Function(int n) questionProgressFn;
  final String Function(int n) badgeProgressFn;
  final String Function(int n) game4PlantedCountFn;
  final String Function(int n) game6TargetSumFn;

  String trophyProgressDetail(int done, int total, String perQ) =>
      trophyProgressDetailFn(done, total, perQ);
  String trophyLockedAchievement(int done, String desc) =>
      trophyLockedAchievementFn(done, desc);
  String questionProgress(int n) => questionProgressFn(n);
  String badgeProgress(int n) => badgeProgressFn(n);
  String game4PlantedCount(int n) => game4PlantedCountFn(n);
  String game6TargetSum(int n) => game6TargetSumFn(n);

  static final vi = AppStringsData(
    appTitle: 'Toan Tu Duy',
    toolbarTitle: 'TOAN TU\nDUY',
    tabMap: 'Bản Đồ',
    tabTrophy: 'Cúp',
    languageTitle: 'CHỌN NGÔN NGỮ',
    languageSubtitle: 'LỰA CHỌN NGÔN NGỮ',
    languageBubble: 'Chào bạn! Hãy\nchọn ngôn ngữ\nnhé!',
    languageVietnamese: 'Tiếng Việt',
    languageEnglish: 'English',
    next: 'Tiếp theo',
    onboardingTitle: 'Chào mừng bé đến\nvới thế giới toán\nhọc!',
    onboardingBody:
        'Cùng Saola Giáo Sư khám phá\nnhững bí ẩn kỳ diệu của các\ncon số và hình khối nhé!',
    getStarted: 'Bắt đầu',
    mapWelcome: 'Chào mừng bạn! Hãy giải đố tại Rừng Số Bí Ẩn nào!',
    mapNowBadge: 'ĐÂY!',
    mapLevelLabels: [
      'Làng Toán Học',
      'Rừng Số Bí Ẩn',
      'Kim Tự Tháp Số',
      'Vườn Thiên Nhiên',
      'Lâu Đài Logic',
      'Thành Phố Cyber',
      'THIÊN HÀ SỐ',
    ],
    trophyAvatarName: 'Bé Thông Minh',
    trophyProgressPill: 'Tiến Trình Học',
    trophyCompletionLabel: 'Tỷ lệ hoàn thành',
    trophyAchievementsTitle: 'Danh Hiệu Đạt Được',
    trophyAchievementsHint: 'Hoàn thành 1 game (10 câu) → mở 1 danh hiệu',
    hintButton: 'Gợi ý',
    deleteButton: 'Xóa',
    checkButton: 'KIỂM TRA',
    checkButtonTitle: 'Kiểm Tra',
    doneButton: 'XONG',
    dialogCompleteTitle: 'Hoàn thành!',
    dialogBackToMap: 'Về bản đồ',
    snackWrong: 'Chưa đúng rồi. Hãy thử lại nhé!',
    snackCorrect: 'Chính xác! Chuyển sang câu tiếp theo...',
    snackAllDone: 'Xuất sắc! Bạn đã hoàn thành tất cả!',
    gameTitles: [
      'Điền số giống nhau',
      'Tìm số liên tiếp',
      'Kim tự tháp số',
      'Trồng cây thông minh',
      'Tư duy tổng hợp',
      'Ma trận số',
      'Mẹo tính nhẩm',
    ],
    gameWelcomes: [
      'Cố lên nào!\nHai ô vuông phải có số giống nhau nhé!',
      'Hãy chọn 4 số liên tiếp rồi bấm Kiểm Tra nhé!',
      'Tìm số còn thiếu để hoàn thành Kim Tự Tháp nhé!',
      'Trồng cây sao cho mỗi hàng và mỗi cột đủ số cây ghi ở rìa nhé!',
      'Chọn số đúng điền vào ô ? để hai phép tính đều đúng nhé!',
      'Điền số còn thiếu sao cho ma trận đúng quy tắc nhé!',
      'Bí kíp: số tận cùng là 5 — lấy phần đầu nhân (phần đầu + 1), rồi thêm 25!',
    ],
    gameHints: _gameHintsVi,
    gameCompleteDialogs: [
      'Bạn đã giải xong 10 phép toán Điền số giống nhau. Giỏi lắm!',
      'Bạn đã giải xong 10 câu Tìm số liên tiếp. Giỏi lắm!',
      'Bạn đã giải xong 10 câu Kim tự tháp số. Giỏi lắm!',
      'Bạn đã trồng xong 10 khu vườn thông minh. Giỏi lắm!',
      'Bạn đã giải xong 10 câu Tư duy tổng hợp. Giỏi lắm!',
      'Bạn đã giải xong 10 ma trận số. Giỏi lắm!',
      'Bạn đã giải xong 10 mẹo tính nhẩm. Giỏi lắm!',
    ],
    gameCardTitles: [
      'ĐIỀN SỐ GIỐNG NHAU',
      '',
      'KIM TỰ THÁP SỐ',
      'TRỒNG CÂY THÔNG MINH',
      '',
      'MA TRẬN SỐ',
      'MẸO TÍNH NHẨM',
    ],
    gameCardSubtitles: [
      null,
      null,
      'Ô trên = tổng hai ô dưới',
      null,
      null,
      null,
      null,
    ],
    game1SelectCell: 'Hãy chọn ô số trước khi nhập nhé!',
    game2PickFour: 'Hãy chọn đủ 4 số liên tiếp nhé!',
    game2FullCells: 'Đã đủ 4 ô rồi! Bấm vào ô để xóa số nhé.',
    game2CardLabel: 'Tìm các số liên tiếp có tích bằng:',
    game3EnterMissing: 'Hãy nhập số còn thiếu nhé!',
    game4WrongGarden: 'Chưa đúng rồi. Xem lại số cây mỗi hàng/cột nhé!',
    game4GardenDone: 'Xuất sắc! Bạn đã trồng xong khu vườn!',
    game4NextGarden: 'Chính xác! Chuyển sang khu vườn tiếp theo...',
    game4Planted: 'Đã trồng',
    game4Instructions:
        'Chạm ô để trồng cây. Mỗi hàng và mỗi cột\nphải đủ số cây ghi ở rìa!',
    game5FillAll: 'Hãy điền đủ các ô ? nhé!',
    game5FullCells: 'Đã đủ ô rồi! Bấm ô để xóa số nhé.',
    game5LevelBadge: 'Mức 5: Lâu Đài Logic',
    game6EnterMissing: 'Hãy nhập số còn thiếu nhé!',
    game6Rules: _game6RulesVi,
    game7EnterAnswer: 'Hãy nhập đáp án nhé!',
    game7WrongHint: 'Chưa đúng rồi. Bấm Gợi ý để xem mẹo nhé!',
    game7AllDone: 'Xuất sắc! Bạn đã thành thạo mẹo tính nhẩm!',
    game7TopicBadge: 'Bình phương số tận cùng 5',
    achievementTitles: [
      'Nhà Điền Số',
      'Thợ Săn Số Liên Tiếp',
      'Kiến Trúc Sư Kim Tự Tháp',
      'Nhà Vườn Thông Minh',
      'Hiệp Sĩ Logic',
      'Bậc Thầy Ma Trận',
      'Thiên Tài Tính Nhẩm',
    ],
    achievementDescs: [
      'Hoàn thành 10 câu Điền số giống nhau',
      'Hoàn thành 10 câu Tìm số liên tiếp',
      'Hoàn thành 10 câu Kim tự tháp số',
      'Hoàn thành 10 khu vườn Trồng cây',
      'Hoàn thành 10 câu Tư duy tổng hợp',
      'Hoàn thành 10 ma trận số',
      'Hoàn thành 10 mẹo tính nhẩm',
    ],
    trophyProgressDetailFn: (d, t, p) => '$d/$t câu • Mỗi câu +$p%',
    trophyLockedAchievementFn: (d, desc) => '$d/10 câu — $desc',
    questionProgressFn: (n) => 'Câu $n/10',
    badgeProgressFn: (n) => '$n/10',
    game4PlantedCountFn: (n) => 'Đã trồng: $n cây',
    game6TargetSumFn: (n) => 'Tổng mục tiêu: $n',
  );

  static final en = AppStringsData(
    appTitle: 'Toan Tu Duy',
    toolbarTitle: 'TOAN TU\nDUY',
    tabMap: 'Map',
    tabTrophy: 'Trophy',
    languageTitle: 'CHOOSE LANGUAGE',
    languageSubtitle: 'SELECT LANGUAGE',
    languageBubble: 'Hello!\nPlease choose\nyour language!',
    languageVietnamese: 'Vietnamese',
    languageEnglish: 'English',
    next: 'Next',
    onboardingTitle: 'Welcome to the\nworld of math\nadventure!',
    onboardingBody:
        'Join Professor Saola to explore\nthe magical mysteries of\nnumbers and shapes!',
    getStarted: 'Get Started',
    mapWelcome: 'Welcome! Let\'s solve puzzles in the Mystery Number Forest!',
    mapNowBadge: 'NOW!',
    mapLevelLabels: [
      'Math Village',
      'Mystery Number Forest',
      'Number Pyramid',
      'Nature Garden',
      'Logic Castle',
      'Cyber City',
      'GALAXY OF NUMBERS',
    ],
    trophyAvatarName: 'Smart Kid',
    trophyProgressPill: 'Learning Progress',
    trophyCompletionLabel: 'Completion rate',
    trophyAchievementsTitle: 'Achievements Earned',
    trophyAchievementsHint: 'Complete 1 game (10 questions) → unlock 1 badge',
    hintButton: 'Hint',
    deleteButton: 'Delete',
    checkButton: 'CHECK',
    checkButtonTitle: 'Check',
    doneButton: 'DONE',
    dialogCompleteTitle: 'Complete!',
    dialogBackToMap: 'Back to map',
    snackWrong: 'Not quite right. Try again!',
    snackCorrect: 'Correct! Moving to the next question...',
    snackAllDone: 'Excellent! You completed everything!',
    gameTitles: [
      'Same Number Fill',
      'Consecutive Numbers',
      'Number Pyramid',
      'Smart Tree Planting',
      'Logic Puzzle',
      'Number Matrix',
      'Mental Math Tricks',
    ],
    gameWelcomes: [
      'You can do it!\nBoth boxes need the same number!',
      'Pick 4 consecutive numbers then tap Check!',
      'Find the missing number to complete the pyramid!',
      'Plant trees so each row and column matches the edge numbers!',
      'Pick the right number for ? so both equations work!',
      'Fill missing numbers so the matrix follows the rules!',
      'Trick: numbers ending in 5 — multiply the front part by (front + 1), then add 25!',
    ],
    gameHints: _gameHintsEn,
    gameCompleteDialogs: [
      'You solved 10 Same Number Fill puzzles. Great job!',
      'You solved 10 Consecutive Number puzzles. Great job!',
      'You solved 10 Number Pyramid puzzles. Great job!',
      'You planted 10 smart gardens. Great job!',
      'You solved 10 Logic puzzles. Great job!',
      'You solved 10 Number Matrix puzzles. Great job!',
      'You mastered 10 mental math tricks. Great job!',
    ],
    gameCardTitles: [
      'SAME NUMBER FILL',
      '',
      'NUMBER PYRAMID',
      'SMART TREE PLANTING',
      '',
      'NUMBER MATRIX',
      'MENTAL MATH TRICKS',
    ],
    gameCardSubtitles: [
      null,
      null,
      'Top cell = sum of two below',
      null,
      null,
      null,
      null,
    ],
    game1SelectCell: 'Please select a cell before typing!',
    game2PickFour: 'Please pick 4 consecutive numbers!',
    game2FullCells: 'All 4 cells filled! Tap a cell to remove a number.',
    game2CardLabel: 'Find consecutive numbers with product:',
    game3EnterMissing: 'Please enter the missing number!',
    game4WrongGarden: 'Not quite right. Check trees in each row/column!',
    game4GardenDone: 'Excellent! You finished this garden!',
    game4NextGarden: 'Correct! Moving to the next garden...',
    game4Planted: 'Planted',
    game4Instructions:
        'Tap a cell to plant a tree. Each row and column\nmust match the edge numbers!',
    game5FillAll: 'Please fill all ? cells!',
    game5FullCells: 'All cells filled! Tap a cell to remove a number.',
    game5LevelBadge: 'Level 5: Logic Castle',
    game6EnterMissing: 'Please enter the missing number!',
    game6Rules: _game6RulesEn,
    game7EnterAnswer: 'Please enter your answer!',
    game7WrongHint: 'Not quite right. Tap Hint to see the trick!',
    game7AllDone: 'Excellent! You mastered the mental math tricks!',
    game7TopicBadge: 'Squaring numbers ending in 5',
    achievementTitles: [
      'Number Filler',
      'Consecutive Hunter',
      'Pyramid Architect',
      'Smart Gardener',
      'Logic Knight',
      'Matrix Master',
      'Mental Math Genius',
    ],
    achievementDescs: [
      'Complete 10 Same Number Fill questions',
      'Complete 10 Consecutive Number questions',
      'Complete 10 Number Pyramid questions',
      'Complete 10 Smart Garden puzzles',
      'Complete 10 Logic puzzles',
      'Complete 10 Number Matrix puzzles',
      'Complete 10 mental math tricks',
    ],
    trophyProgressDetailFn: (d, t, p) => '$d/$t questions • +$p% each',
    trophyLockedAchievementFn: (d, desc) => '$d/10 — $desc',
    questionProgressFn: (n) => 'Question $n/10',
    badgeProgressFn: (n) => '$n/10',
    game4PlantedCountFn: (n) => 'Planted: $n trees',
    game6TargetSumFn: (n) => 'Target sum: $n',
  );
}

const _game6RulesVi = [
  'Mỗi hàng có tổng bằng 15',
  'Mỗi hàng có tổng bằng 15',
  'Mỗi hàng có tổng bằng 15',
  'Mỗi hàng có tổng bằng 15',
  'Mỗi cột cũng có tổng bằng 15',
  'Mỗi hàng có tổng bằng 20',
  'Mỗi hàng có tổng bằng 24',
  'Ma trận 4×4 — mỗi hàng tổng bằng 34',
  'Ma trận 4×4 — mỗi hàng tổng bằng 34',
  'Ma trận 4×4 — hàng, cột đều tổng 34',
];

const _game6RulesEn = [
  'Each row sums to 15',
  'Each row sums to 15',
  'Each row sums to 15',
  'Each row sums to 15',
  'Each column also sums to 15',
  'Each row sums to 20',
  'Each row sums to 24',
  '4×4 matrix — each row sums to 34',
  '4×4 matrix — each row sums to 34',
  '4×4 matrix — rows and columns sum to 34',
];

const _gameHintsVi = [
  [
    '💡 Hai ô cùng số!\n32 ÷ 4 = 8\n32 - 24 = 8\n→ Điền 32 vào cả hai ô.',
    '💡 Thử số 32:\n32 ÷ 2 = 16\n32 - 16 = 16\nHai vế bằng nhau!',
    '💡 Số 18:\n18 × 2 = 36\n18 + 18 = 36\nĐiền 18 nhé!',
    '💡 Số 6:\n6 + 6 = 12\n6 × 2 = 12\nCùng một số đó!',
    '💡 Số 18:\n18 ÷ 3 = 6\n18 - 12 = 6\nĐáp án là 18.',
    '💡 Số 12:\n12 × 3 = 36\n12 + 24 = 36\nĐiền 12 vào hai ô.',
    '💡 Số 14:\n14 - 7 = 7\n14 ÷ 2 = 7\nHai ô đều là 14!',
    '💡 Số 40:\n40 ÷ 5 = 8\n40 - 32 = 8\nThử điền 40 nhé!',
    '💡 Số 15:\n15 × 4 = 60\n15 + 45 = 60\nĐáp án là 15.',
    '💡 Số 5:\n5 + 10 = 15\n5 × 3 = 15\nCùng số 5 đó!',
  ],
  [
    '💡 7 × 8 × 9 × 10 = 5040\nChọn lần lượt 7, 8, 9, 10!',
    '💡 8 × 9 × 10 × 11 = 7920',
    '💡 9 × 10 × 11 × 12 = 11880',
    '💡 10 × 11 × 12 × 13 = 17160',
    '💡 11 × 12 × 13 × 14 = 24024',
    '💡 12 × 13 × 14 × 15 = 32760',
    '💡 1 × 2 × 3 × 4 = 24',
    '💡 2 × 3 × 4 × 5 = 120',
    '💡 3 × 4 × 5 × 6 = 360',
    '💡 4 × 5 × 6 × 7 = 840',
  ],
  [
    '💡 15 - 8 = 7\nÔ trên = tổng hai ô dưới!',
    '💡 12 - 5 = 7',
    '💡 20 - 12 = 8',
    '💡 18 - 9 = 9',
    '💡 25 - 10 = 15',
    '💡 14 - 6 = 8',
    '💡 30 - 18 = 12',
    '💡 11 - 4 = 7',
    '💡 16 - 9 = 7',
    '💡 22 - 13 = 9',
  ],
  [
    '💡 Trồng 4 góc và 1 cây ở giữa (hình chữ X).',
    '💡 Một cây giữa, cộng 4 cây trên–dưới–trái–phải (hình chữ thập).',
    '💡 Mỗi hàng 2 cây, mỗi cột 2 cây.',
    '💡 4 góc và 4 ô giữa (hình con suốt).',
    '💡 Trồng kiểu bàn cờ xen kẽ.',
    '💡 Trồng theo viền tạo hình kim cương.',
    '💡 Trồng kín viền ngoài, để trống 4 ô giữa.',
    '💡 Hai cụm 2×2 ở góc trên-trái và dưới-phải.',
    '💡 Trồng theo đường chéo từ trên-trái xuống dưới-phải.',
    '💡 Trồng theo đường chéo từ trên-phải xuống dưới-trái.',
  ],
  [
    '💡 Hàng 1: 12 - 5 = 7\nHàng 2: 7 - 4 = 3',
    '💡 10 - 4 = 6\n9 - 5 = 4',
    '💡 9 - 3 = 6\n5 + 2 = 7',
    '💡 8 - 2 = 6\n10 - 4 = 6',
    '💡 11 - 3 = 8\n9 - 5 = 4',
    '💡 12 - 5 = 7\n6 + 4 = 10',
    '💡 14 - 6 = 8\n12 - 5 = 7',
    '💡 10 ÷ 2 = 5\n8 - 3 = 5',
    '💡 16 - 7 = 9\n15 - 6 = 9',
    '💡 15 - 8 = 7\n12 - 4 = 8',
  ],
  [
    '💡 Hàng 3: 4 + 3 + ? = 15 → ? = 8',
    '💡 Hàng 1: ? + 7 + 6 = 15 → ? = 2',
    '💡 Hàng 2: ? + 5 + 1 = 15 → ? = 9',
    '💡 Hàng 3: 4 + ? + 8 = 15 → ? = 3',
    '💡 Cột 3: 6 + 1 + 8 = 15 → ô trên là 6',
    '💡 Hàng 1: 7 + 8 + ? = 20 → ? = 5',
    '💡 Hàng 1: 9 + ? + 8 = 24 → ? = 7',
    '💡 Hàng 4: 4 + 15 + 14 + ? = 34 → ? = 1',
    '💡 Hàng 3: 9 + 6 + ? + 12 = 34 → ? = 7',
    '💡 Hàng 1: ? + 14 + 15 + 4 = 34 → ? = 1',
  ],
  [
    '💡 45²:\n4 × (4+1) = 4 × 5 = 20\nThêm 25 → 2025',
    '💡 35²:\n3 × 4 = 12\nThêm 25 → 1225',
    '💡 25²:\n2 × 3 = 6\nThêm 25 → 625',
    '💡 55²:\n5 × 6 = 30\nThêm 25 → 3025',
    '💡 65²:\n6 × 7 = 42\nThêm 25 → 4225',
    '💡 75²:\n7 × 8 = 56\nThêm 25 → 5625',
    '💡 85²:\n8 × 9 = 72\nThêm 25 → 7225',
    '💡 15²:\n1 × 2 = 2\nThêm 25 → 225',
    '💡 95²:\n9 × 10 = 90\nThêm 25 → 9025',
    '💡 105²:\n10 × 11 = 110\nThêm 25 → 11025',
  ],
];

const _gameHintsEn = [
  [
    '💡 Same number in both!\n32 ÷ 4 = 8\n32 - 24 = 8\n→ Fill 32 in both boxes.',
    '💡 Try 32:\n32 ÷ 2 = 16\n32 - 16 = 16\nBoth sides match!',
    '💡 Number 18:\n18 × 2 = 36\n18 + 18 = 36\nFill 18!',
    '💡 Number 6:\n6 + 6 = 12\n6 × 2 = 12\nSame number!',
    '💡 Number 18:\n18 ÷ 3 = 6\n18 - 12 = 6\nAnswer is 18.',
    '💡 Number 12:\n12 × 3 = 36\n12 + 24 = 36\nFill 12 in both.',
    '💡 Number 14:\n14 - 7 = 7\n14 ÷ 2 = 7\nBoth boxes are 14!',
    '💡 Number 40:\n40 ÷ 5 = 8\n40 - 32 = 8\nTry 40!',
    '💡 Number 15:\n15 × 4 = 60\n15 + 45 = 60\nAnswer is 15.',
    '💡 Number 5:\n5 + 10 = 15\n5 × 3 = 15\nSame number 5!',
  ],
  [
    '💡 7 × 8 × 9 × 10 = 5040\nPick 7, 8, 9, 10 in order!',
    '💡 8 × 9 × 10 × 11 = 7920',
    '💡 9 × 10 × 11 × 12 = 11880',
    '💡 10 × 11 × 12 × 13 = 17160',
    '💡 11 × 12 × 13 × 14 = 24024',
    '💡 12 × 13 × 14 × 15 = 32760',
    '💡 1 × 2 × 3 × 4 = 24',
    '💡 2 × 3 × 4 × 5 = 120',
    '💡 3 × 4 × 5 × 6 = 360',
    '💡 4 × 5 × 6 × 7 = 840',
  ],
  [
    '💡 15 - 8 = 7\nTop = sum of two below!',
    '💡 12 - 5 = 7',
    '💡 20 - 12 = 8',
    '💡 18 - 9 = 9',
    '💡 25 - 10 = 15',
    '💡 14 - 6 = 8',
    '💡 30 - 18 = 12',
    '💡 11 - 4 = 7',
    '💡 16 - 9 = 7',
    '💡 22 - 13 = 9',
  ],
  [
    '💡 Plant 4 corners and 1 center (X shape).',
    '💡 One center tree plus 4 around it (cross shape).',
    '💡 2 trees per row and column.',
    '💡 4 corners and 4 middle cells (ring shape).',
    '💡 Checkerboard pattern.',
    '💡 Plant along the border in a diamond.',
    '💡 Fill the outer border, leave 4 center empty.',
    '💡 Two 2×2 blocks at top-left and bottom-right.',
    '💡 Diagonal from top-left to bottom-right.',
    '💡 Diagonal from top-right to bottom-left.',
  ],
  [
    '💡 Row 1: 12 - 5 = 7\nRow 2: 7 - 4 = 3',
    '💡 10 - 4 = 6\n9 - 5 = 4',
    '💡 9 - 3 = 6\n5 + 2 = 7',
    '💡 8 - 2 = 6\n10 - 4 = 6',
    '💡 11 - 3 = 8\n9 - 5 = 4',
    '💡 12 - 5 = 7\n6 + 4 = 10',
    '💡 14 - 6 = 8\n12 - 5 = 7',
    '💡 10 ÷ 2 = 5\n8 - 3 = 5',
    '💡 16 - 7 = 9\n15 - 6 = 9',
    '💡 15 - 8 = 7\n12 - 4 = 8',
  ],
  [
    '💡 Row 3: 4 + 3 + ? = 15 → ? = 8',
    '💡 Row 1: ? + 7 + 6 = 15 → ? = 2',
    '💡 Row 2: ? + 5 + 1 = 15 → ? = 9',
    '💡 Row 3: 4 + ? + 8 = 15 → ? = 3',
    '💡 Col 3: 6 + 1 + 8 = 15 → top cell is 6',
    '💡 Row 1: 7 + 8 + ? = 20 → ? = 5',
    '💡 Row 1: 9 + ? + 8 = 24 → ? = 7',
    '💡 Row 4: 4 + 15 + 14 + ? = 34 → ? = 1',
    '💡 Row 3: 9 + 6 + ? + 12 = 34 → ? = 7',
    '💡 Row 1: ? + 14 + 15 + 4 = 34 → ? = 1',
  ],
  [
    '💡 45²:\n4 × (4+1) = 4 × 5 = 20\nAdd 25 → 2025',
    '💡 35²:\n3 × 4 = 12\nAdd 25 → 1225',
    '💡 25²:\n2 × 3 = 6\nAdd 25 → 625',
    '💡 55²:\n5 × 6 = 30\nAdd 25 → 3025',
    '💡 65²:\n6 × 7 = 42\nAdd 25 → 4225',
    '💡 75²:\n7 × 8 = 56\nAdd 25 → 5625',
    '💡 85²:\n8 × 9 = 72\nAdd 25 → 7225',
    '💡 15²:\n1 × 2 = 2\nAdd 25 → 225',
    '💡 95²:\n9 × 10 = 90\nAdd 25 → 9025',
    '💡 105²:\n10 × 11 = 110\nAdd 25 → 11025',
  ],
];
