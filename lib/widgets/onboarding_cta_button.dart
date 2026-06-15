import 'package:flutter/material.dart';
import 'package:tuduynhi/theme/app_colors.dart';

/// Nút vàng CTA — Material + InkWell + Text bold (không shadow lồng nhau).
class OnboardingCtaButton extends StatelessWidget {
  const OnboardingCtaButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Material(
        color: AppColors.secondaryContainer,
        borderRadius: BorderRadius.circular(48),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(48),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(48),
              border: Border.all(
                color: const Color(0xFF544600),
                width: 3,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF544600),
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.arrow_forward,
                  color: Color(0xFF544600),
                  size: 22,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
