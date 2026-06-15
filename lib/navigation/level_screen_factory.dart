import 'package:flutter/material.dart';
import 'package:tuduynhi/screens/game1_same_number_screen.dart';
import 'package:tuduynhi/screens/game2_consecutive_screen.dart';
import 'package:tuduynhi/screens/game3_pyramid_screen.dart';
import 'package:tuduynhi/screens/game4_tree_screen.dart';
import 'package:tuduynhi/screens/game5_logic_screen.dart';
import 'package:tuduynhi/screens/game6_matrix_screen.dart';
import 'package:tuduynhi/screens/game7_mental_math_screen.dart';

/// Tạo màn game khi bấm level — không khởi tạo sẵn lúc mở bản đồ.
Widget buildLevelScreen(int level) {
  return switch (level) {
    1 => const Game1SameNumberScreen(),
    2 => const Game2ConsecutiveScreen(),
    3 => const Game3PyramidScreen(),
    4 => const Game4TreeScreen(),
    5 => const Game5LogicScreen(),
    6 => const Game6MatrixScreen(),
    7 => const Game7MentalMathScreen(),
    _ => const SizedBox.shrink(),
  };
}
