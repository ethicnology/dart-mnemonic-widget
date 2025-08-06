import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:bip39_mnemonic/bip39_mnemonic.dart' as bip39;

import 'package:mnemonic_widget/config.dart';
import 'package:mnemonic_widget/presentation/mnemonic_sentence_widget.dart';
import 'package:mnemonic_widget/presentation/submit_button.dart';
import 'package:mnemonic_widget/cubit.dart';
import 'package:mnemonic_widget/state.dart';

class MnemonicWidget extends StatelessWidget {
  final Function(bip39.Mnemonic) onSubmit;
  final MnemonicConfig config;

  const MnemonicWidget({
    super.key,
    required this.onSubmit,
    required this.config,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MnemonicCubit(config),
      child: _MnemonicView(onSubmit: onSubmit),
    );
  }
}

class _MnemonicView extends StatelessWidget {
  final Function(bip39.Mnemonic) onSubmit;

  const _MnemonicView({required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MnemonicCubit, MnemonicState>(
      builder: (context, state) {
        return SingleChildScrollView(
          child: Column(
            children: [
              if (state.config.allowMultipleMnemonicLength) ...[
                MnemonicLengthSelector(
                  currentLength: state.length,
                  onChanged:
                      (length) => context
                          .read<MnemonicCubit>()
                          .changeMnemonicLength(length),
                ),
                const Gap(16),
              ],

              MnemonicSentenceWidget(
                words: state.words,
                language: state.config.language,
                allowAutoFillWords: state.config.allowAutoFillWords,
                onWordChanged:
                    (index, word) =>
                        context.read<MnemonicCubit>().updateWord(index, word),
              ),

              if (state.config.allowPassphrase) ...[
                const Gap(16),
                _TextInputField(
                  label: 'Passphrase',
                  hint: 'Optional Passphrase',
                  value: state.passphrase,
                  onChanged:
                      (value) =>
                          context.read<MnemonicCubit>().updatePassphrase(value),
                ),
              ],

              if (state.error != null) ...[
                const Gap(16),
                Text(state.error.toString()),
              ],

              const Gap(16),
              SubmitButton(
                label: state.config.submitLabel,
                onPressed: () => _handleSubmit(context),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _handleSubmit(BuildContext context) async {
    final cubit = context.read<MnemonicCubit>();
    final result = await cubit.validateAndSubmit();
    if (result != null) {
      onSubmit(result);
    }
  }
}

class MnemonicLengthSelector extends StatelessWidget {
  final bip39.MnemonicLength currentLength;
  final Function(bip39.MnemonicLength) onChanged;

  const MnemonicLengthSelector({
    super.key,
    required this.currentLength,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButton<bip39.MnemonicLength>(
      value: currentLength,
      underline: const SizedBox(),
      items:
          bip39.MnemonicLength.values
              .map(
                (length) => DropdownMenuItem(
                  value: length,
                  child: Text('${length.words} words'),
                ),
              )
              .toList(),
      onChanged: (value) => onChanged(value ?? bip39.MnemonicLength.words12),
    );
  }
}

class _TextInputField extends StatelessWidget {
  final String label;
  final String hint;
  final String value;
  final Function(String) onChanged;

  const _TextInputField({
    required this.label,
    required this.hint,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const Gap(8),
        TextField(
          controller: TextEditingController(text: value),
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            border: const OutlineInputBorder(),
          ),
        ),
      ],
    );
  }
}
