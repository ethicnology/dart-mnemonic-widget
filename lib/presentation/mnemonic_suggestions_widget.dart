import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mnemonic_widget/cubit.dart';
import 'package:mnemonic_widget/state.dart';
import 'package:mnemonic_widget/presentation/mnemonic_hint_widget.dart';

class MnemonicSuggestionsWidget extends StatelessWidget {
  const MnemonicSuggestionsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MnemonicCubit, MnemonicState>(
      builder: (context, state) {
        const height = 50.0;
        final currentWord = state.currentWord;
        final language = state.config.language;
        final allowAutoFill = state.config.allowAutoFillWords;
        final hints = language.list.where(
          (word) => word.startsWith(currentWord),
        );

        if (allowAutoFill && hints.length == 1 && hints.first != currentWord) {
          WidgetsBinding.instance.addPostFrameCallback(
            (_) => _onHintSelected(context, hints.first),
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
                onTap: () => _onHintSelected(context, hint),
              );
            },
          ),
        );
      },
    );
  }

  void _onHintSelected(BuildContext context, String hint) {
    final cubit = context.read<MnemonicCubit>();
    cubit.updateWord(cubit.state.focusedIndex, hint);
    cubit.focusNext(context);
  }
}
