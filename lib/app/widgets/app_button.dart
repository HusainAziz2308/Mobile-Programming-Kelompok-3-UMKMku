import 'package:flutter/material.dart';
import 'package:umkmku/app/theme/app_theme.dart';

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool outlined;

  const AppButton(this.label, {super.key, this.onTap, this.outlined = false});

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(14));
    const text = TextStyle(fontSize: 15, fontWeight: FontWeight.w800);
    return SizedBox(
      height: 52,
      width: double.infinity,
      child: outlined
          ? OutlinedButton(
              onPressed: onTap,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.green,
                side: const BorderSide(color: AppColors.green),
                shape: shape,
                textStyle: text,
              ),
              child: Text(label),
            )
          : FilledButton(
              onPressed: onTap,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.green,
                foregroundColor: Colors.white,
                shape: shape,
                textStyle: text,
              ),
              child: Text(label),
            ),
    );
  }
}
