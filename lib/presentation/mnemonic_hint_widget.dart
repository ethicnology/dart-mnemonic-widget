import 'package:flutter/material.dart';

class MnemonicHintWidget extends StatelessWidget {
  final String word;
  final VoidCallback onTap;

  const MnemonicHintWidget({
    super.key,
    required this.word,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: Colors.grey[100],
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: Center(child: Text(word)),
      ),
    );
  }
}
