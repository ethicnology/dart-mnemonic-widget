import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:mnemonic_widget/cubit.dart';
import 'package:mnemonic_widget/state.dart';

class MnemonicWordWidget extends StatefulWidget {
  final int index;

  const MnemonicWordWidget({super.key, required this.index});

  @override
  State<MnemonicWordWidget> createState() => _MnemonicWordWidgetState();
}

class _MnemonicWordWidgetState extends State<MnemonicWordWidget> {
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    final word = context.read<MnemonicCubit>().state.words[widget.index];
    controller = TextEditingController(text: word);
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
    return BlocListener<MnemonicCubit, MnemonicState>(
      listenWhen:
          (previous, current) =>
              previous.words[widget.index] != current.words[widget.index],
      listener: (context, state) {
        if (controller.text != state.words[widget.index]) {
          controller.text = state.words[widget.index];
        }
      },
      child: BlocBuilder<MnemonicCubit, MnemonicState>(
        builder: (context, state) {
          final cubit = context.read<MnemonicCubit>();
          final word = state.words[widget.index];
          final focusNode = state.focusNodes[widget.index];
          final isValidWord = state.config.language.isValid(word);

          return Row(
            children: [
              Container(
                height: 34,
                width: 34,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color:
                      word.isEmpty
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
                  focusNode: focusNode,
                  onChanged: (value) => cubit.updateWord(widget.index, value),
                  onEditingComplete: () => cubit.focusNext(context),
                  enableSuggestions: false,
                  autocorrect: false,
                  decoration: const InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              if (word.isNotEmpty)
                IconButton(
                  onPressed: () {
                    controller.clear();
                    cubit.updateWord(widget.index, '');
                  },
                  icon: const Icon(Icons.close, size: 24),
                  padding: EdgeInsets.zero,
                ),
            ],
          );
        },
      ),
    );
  }
}
