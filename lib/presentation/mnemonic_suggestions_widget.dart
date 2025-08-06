import 'package:bip39_mnemonic/bip39_mnemonic.dart' as bip39;
import 'package:flutter/material.dart';
import 'package:mnemonic_widget/presentation/mnemonic_hint_widget.dart';

class MnemonicSuggestionsWidget extends StatelessWidget {
  final String currentWord;
  final bip39.Language language;
  final bool allowAutoFill;
  final Function(String) onHintSelected;

  const MnemonicSuggestionsWidget({
    super.key,
    required this.currentWord,
    required this.language,
    required this.allowAutoFill,
    required this.onHintSelected,
  });

  @override
  Widget build(BuildContext context) {
    const height = 50.0;
    final hints = language.list.where((word) => word.startsWith(currentWord));

    if (allowAutoFill && hints.length == 1 && hints.first != currentWord) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => onHintSelected(hints.first),
      );
    }

    if (hints.length == 1 && hints.first == currentWord) {
      return const SizedBox(height: height);
    }

    return SizedBox(
      height: height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: hints.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final hint = hints.elementAt(index);
          return MnemonicHintWidget(
            word: hint,
            onTap: () => onHintSelected(hint),
          );
        },
      ),
    );
  }
}
