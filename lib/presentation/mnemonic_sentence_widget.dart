import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:mnemonic_widget/cubit.dart';
import 'package:mnemonic_widget/state.dart';
import 'package:mnemonic_widget/presentation/mnemonic_suggestions_widget.dart';
import 'package:mnemonic_widget/presentation/mnemonic_word_widget.dart';

class MnemonicSentenceWidget extends StatelessWidget {
  const MnemonicSentenceWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<MnemonicCubit, MnemonicState>(
      listenWhen:
          (previous, current) => previous.words.length != current.words.length,
      listener: (context, state) {
        context.read<MnemonicCubit>().initializeFocusListeners();
      },
      child: BlocBuilder<MnemonicCubit, MnemonicState>(
        builder: (context, state) {
          const columns = 2;
          final splitIndex = (state.words.length / columns).floor();
          final leftWords = List.generate(
            splitIndex,
            (i) => (index: i, word: state.words[i]),
          );
          final rightWords = List.generate(
            state.words.length - splitIndex,
            (i) => (index: i + splitIndex, word: state.words[i + splitIndex]),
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
                                (entry) =>
                                    MnemonicWordWidget(index: entry.index),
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
                                (entry) =>
                                    MnemonicWordWidget(index: entry.index),
                              )
                              .toList(),
                    ),
                  ),
                ],
              ),
              const Gap(16),
              const MnemonicSuggestionsWidget(),
            ],
          );
        },
      ),
    );
  }
}
