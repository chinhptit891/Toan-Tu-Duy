import 'package:flutter/material.dart';
import 'package:tuduynhi/theme/app_colors.dart';

/// Chữ trên nút bấm — font hệ thống + bold (không w800, không Google Fonts).
const gameButtonTextStyle = TextStyle(
  fontSize: 22,
  fontWeight: FontWeight.bold,
  color: Color(0xFF6E5C00),
);

/// Nút pill — Material + InkWell + Text (pattern đã verify trên Game 1).
class GamePillButton extends StatelessWidget {
  const GamePillButton({
    super.key,
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    this.onPressed,
    this.icon,
    this.fontSize = 15,
    this.verticalPadding = 14,
  });

  final String label;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback? onPressed;
  final IconData? icon;
  final double fontSize;
  final double verticalPadding;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      elevation: 3,
      shadowColor: Colors.black26,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(999),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: verticalPadding),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18, color: textColor),
                const SizedBox(width: 6),
              ],
              Text(
                label,
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Nút số tròn cho keypad.
class GameNumButton extends StatelessWidget {
  const GameNumButton({
    super.key,
    required this.label,
    this.onPressed,
    this.height = 50,
  });

  final String label;
  final VoidCallback? onPressed;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.secondaryContainer,
      elevation: 3,
      shadowColor: Colors.black26,
      shape: const CircleBorder(
        side: BorderSide(color: AppColors.secondaryFixedDim, width: 2),
      ),
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: SizedBox(
          height: height,
          child: Center(child: Text(label, style: gameButtonTextStyle)),
        ),
      ),
    );
  }
}

/// Alias giữ tương thích màn game 2–7.
class GameColoredButton extends StatelessWidget {
  const GameColoredButton({
    super.key,
    required this.label,
    required this.onPressed,
    required this.backgroundColor,
    required this.borderColor,
    required this.textColor,
    this.icon,
    this.height = 52,
    this.fontSize = 16,
    this.pill = true,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;
  final IconData? icon;
  final double height;
  final double fontSize;
  final bool pill;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: expand ? double.infinity : null,
      height: height,
      child: GamePillButton(
        label: label,
        icon: icon,
        fontSize: fontSize,
        backgroundColor: backgroundColor,
        textColor: textColor,
        onPressed: onPressed,
        verticalPadding: (height - fontSize) / 2 - 2,
      ),
    );
  }
}
