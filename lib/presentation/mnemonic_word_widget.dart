import 'package:bip39_mnemonic/bip39_mnemonic.dart' as bip39;
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class MnemonicWordWidget extends StatefulWidget {
  final int index;
  final String word;
  final bip39.Language language;
  final FocusNode focusNode;
  final Function(int, String) onWordChanged;
  final VoidCallback onComplete;

  const MnemonicWordWidget({
    super.key,
    required this.index,
    required this.word,
    required this.language,
    required this.focusNode,
    required this.onWordChanged,
    required this.onComplete,
  });

  @override
  State<MnemonicWordWidget> createState() => _MnemonicWordWidget();
}

class _MnemonicWordWidget extends State<MnemonicWordWidget> {
  late final TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: widget.word);
  }

  @override
  void didUpdateWidget(MnemonicWordWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.word != widget.word) controller.text = widget.word;
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  String get displayIndex {
    final displayIndex = widget.index + 1;
    return displayIndex < 10 ? '0$displayIndex' : '$displayIndex';
  }

  @override
  Widget build(BuildContext context) {
    final isValidWord = widget.language.isValid(widget.word);

    return Row(
      children: [
        Container(
          height: 34,
          width: 34,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color:
                widget.word.isEmpty
                    ? Colors.grey
                    : isValidWord
                    ? Colors.green
                    : Colors.red,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            displayIndex,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const Gap(4),
        Expanded(
          child: TextField(
            controller: controller,
            focusNode: widget.focusNode,
            onChanged: (value) => widget.onWordChanged(widget.index, value),
            onEditingComplete: widget.onComplete,
            enableSuggestions: false,
            autocorrect: false,
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
              focusedBorder: OutlineInputBorder(borderSide: BorderSide.none),
            ),
          ),
        ),
        if (controller.text.isNotEmpty)
          IconButton(
            onPressed: () {
              controller.clear();
              widget.onWordChanged(widget.index, '');
            },
            icon: const Icon(Icons.close, size: 24),
            padding: EdgeInsets.zero,
          ),
      ],
    );
  }
}
