import 'package:flutter/material.dart';

class StatusBadge extends StatelessWidget {
  final String text;
  const StatusBadge(this.text, {super.key});

  (Color, Color) get _colors => switch (text) {
        'Diproses' || 'Menunggu' => (const Color(0xFF8A5A00), const Color(0xFFFCEBC4)),
        'Dikirim' || 'Aktif' || 'Tayang' || 'Terverifikasi' =>
          (const Color(0xFF145A41), const Color(0xFFDDEFE5)),
        'Dilaporkan' => (const Color(0xFFA63F18), const Color(0xFFFADFD3)),
        _ => (const Color(0xFF3C4A43), const Color(0xFFEFE7D8)),
      };

  @override
  Widget build(BuildContext context) {
    final (fg, bg) = _colors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(10)),
      child: Text(text, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: fg)),
    );
  }
}
