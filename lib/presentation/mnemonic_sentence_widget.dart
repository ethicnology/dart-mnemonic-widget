import 'package:bip39_mnemonic/bip39_mnemonic.dart' as bip39;
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mnemonic_widget/presentation/mnemonic_suggestions_widget.dart';
import 'package:mnemonic_widget/presentation/mnemonic_word_widget.dart';

class MnemonicSentenceWidget extends StatefulWidget {
  final List<String> words;
  final bip39.Language language;
  final bool allowAutoFillWords;
  final Function(int, String) onWordChanged;

  const MnemonicSentenceWidget({
    super.key,
    required this.words,
    required this.language,
    required this.allowAutoFillWords,
    required this.onWordChanged,
  });

  @override
  State<MnemonicSentenceWidget> createState() => _MnemonicSentenceWidgetState();
}

class _MnemonicSentenceWidgetState extends State<MnemonicSentenceWidget> {
  List<FocusNode> focusNodes = [];
  int focusedIndex = 0;

  @override
  void initState() {
    super.initState();
    _initializeFocusNodes();
  }

  @override
  void didUpdateWidget(MnemonicSentenceWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.words.length != widget.words.length) {
      _disposeFocusNodes();
      _initializeFocusNodes();
      focusedIndex = 0;
    }
  }

  @override
  void dispose() {
    _disposeFocusNodes();
    super.dispose();
  }

  void _initializeFocusNodes() {
    focusNodes = List.generate(
      widget.words.length,
      (index) =>
          FocusNode()..addListener(() {
            final newFocusedIndex = focusNodes.indexWhere(
              (node) => node.hasFocus,
            );
            if (newFocusedIndex != -1 && focusedIndex != newFocusedIndex) {
              setState(() => focusedIndex = newFocusedIndex);
            }
          }),
    );
  }

  void _disposeFocusNodes() {
    for (final node in focusNodes) {
      node.dispose();
    }
    focusNodes.clear();
  }

  void _focusNext(int nextIndex) {
    if (nextIndex < widget.words.length &&
        nextIndex >= 0 &&
        nextIndex < focusNodes.length) {
      FocusScope.of(context).requestFocus(focusNodes[nextIndex]);
    }
  }

  @override
  Widget build(BuildContext context) {
    const columns = 2;
    final splitIndex = (widget.words.length / columns).floor();
    final leftWords = List.generate(
      splitIndex,
      (i) => (index: i, word: widget.words[i]),
    );
    final rightWords = List.generate(
      widget.words.length - splitIndex,
      (i) => (index: i + splitIndex, word: widget.words[i + splitIndex]),
    );

    return Column(
      children: [
        Row(
          spacing: 16,
          children: [
            Expanded(
              child: Column(
                spacing: 16,
                children:
                    leftWords
                        .map(
                          (entry) => MnemonicWordWidget(
                            index: entry.index,
                            word: entry.word,
                            language: widget.language,
                            focusNode: focusNodes[entry.index],
                            onWordChanged: widget.onWordChanged,
                            onComplete: () => _focusNext(entry.index + 1),
                          ),
                        )
                        .toList(),
              ),
            ),
            Expanded(
              child: Column(
                spacing: 16,
                children:
                    rightWords
                        .map(
                          (entry) => MnemonicWordWidget(
                            index: entry.index,
                            word: entry.word,
                            language: widget.language,
                            focusNode: focusNodes[entry.index],
                            onWordChanged: widget.onWordChanged,
                            onComplete: () => _focusNext(entry.index + 1),
                          ),
                        )
                        .toList(),
              ),
            ),
          ],
        ),
        const Gap(16),
        MnemonicSuggestionsWidget(
          currentWord:
              focusedIndex < widget.words.length
                  ? widget.words[focusedIndex]
                  : '',
          language: widget.language,
          allowAutoFill: widget.allowAutoFillWords,
          onHintSelected: (hint) {
            widget.onWordChanged(focusedIndex, hint);
            _focusNext(focusedIndex + 1);
          },
        ),
      ],
    );
  }
}
