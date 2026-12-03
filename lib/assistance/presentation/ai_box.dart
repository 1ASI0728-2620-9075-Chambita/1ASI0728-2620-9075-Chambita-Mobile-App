import 'package:flutter/material.dart';

import '../../core/theme.dart';

/// Box of the AI convention of the style guide: orange background, "IA" badge and the
/// "Sugerido por IA" label, so the user knows the text was generated and decides on it.
class AiBox extends StatelessWidget {
  const AiBox({super.key, required this.title, required this.label, required this.children});

  final String title;
  final String label;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: ChambitaColors.orangeSoft,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ChambitaColors.orangeChip),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(color: ChambitaColors.primary, borderRadius: BorderRadius.circular(6)),
            child: const Text('IA', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w700))),
          Text(label, style: const TextStyle(fontSize: 12, color: ChambitaColors.orangeInk)),
        ]),
        const SizedBox(height: 10),
        ...children,
      ]),
    );
  }
}

/// One line of a list of suggestions.
class AiBullet extends StatelessWidget {
  const AiBullet({super.key, required this.text, this.icon = Icons.lightbulb_outline});

  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, size: 18, color: ChambitaColors.orangeInk),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 14, color: ChambitaColors.softText))),
        ]),
      );
}
