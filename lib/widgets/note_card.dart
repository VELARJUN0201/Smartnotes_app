import 'package:flutter/material.dart';

class NoteCard extends StatelessWidget {
  final Widget child;

  const NoteCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,

      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),

      child: child,
    );
  }
}
