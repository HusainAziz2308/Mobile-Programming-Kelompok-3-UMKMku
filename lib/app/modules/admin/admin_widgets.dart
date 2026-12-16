import 'package:flutter/material.dart';
import 'package:umkmku/app/theme/app_theme.dart';

class AdminStat extends StatelessWidget {
  final String label;
  final String value;
  const AdminStat(this.label, this.value, {super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration:
            BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
          ],
        ),
      ),
    );
  }
}

/// Tabel sederhana: kolom pertama flex 2, kolom terakhir lebar tetap (aksi).
class AdminTable extends StatelessWidget {
  final List<String> heads;
  final List<List<Widget>> rows;
  final double actionWidth;

  const AdminTable({
    super.key,
    required this.heads,
    required this.rows,
    this.actionWidth = 150,
  });

  Widget _line(List<Widget> cells) {
    final last = cells.length - 1;
    return Row(
      children: [
        for (var i = 0; i < cells.length; i++)
          if (i == last)
            SizedBox(width: actionWidth, child: cells[i])
          else
            Expanded(
              flex: i == 0 ? 2 : 1,
              child: Align(alignment: Alignment.centerLeft, child: cells[i]),
            ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration:
          BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          _line([
            for (final h in heads)
              Text(h,
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.muted)),
          ]),
          for (final r in rows) ...[
            const Divider(height: 24),
            _line(r),
          ],
        ],
      ),
    );
  }
}

class AdminBars extends StatelessWidget {
  final List<double> values; // 0.0 - 1.0
  const AdminBars(this.values, {super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (final v in values)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: FractionallySizedBox(
                  heightFactor: v,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: AppColors.green,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class AdminButton extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback? onTap;
  final bool filled;

  const AdminButton(this.label,
      {super.key, this.color = AppColors.green, this.onTap, this.filled = false});

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(10));
    return filled
        ? FilledButton(
            onPressed: onTap ?? () {},
            style: FilledButton.styleFrom(
                backgroundColor: color, minimumSize: const Size(0, 44), shape: shape),
            child: Text(label),
          )
        : OutlinedButton(
            onPressed: onTap ?? () {},
            style: OutlinedButton.styleFrom(
                foregroundColor: color,
                side: BorderSide(color: color),
                minimumSize: const Size(0, 44),
                shape: shape),
            child: Text(label),
          );
  }
}

class AdminTitle extends StatelessWidget {
  final String text;
  const AdminTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) =>
      Text(text, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800));
}
