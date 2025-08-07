import 'package:flutter/material.dart';
import 'package:bip39_mnemonic/bip39_mnemonic.dart' as bip39;
import 'package:mnemonic_widget/config.dart';

import 'package:dart_mappable/dart_mappable.dart';

part 'state.mapper.dart';

@MappableClass()
class MnemonicState with MnemonicStateMappable {
  final bip39.MnemonicLength length;
  final List<String> words;
  final String passphrase;
  final String label;
  final Exception? error;
  final MnemonicConfig config;
  final int focusedIndex;
  final List<FocusNode> focusNodes;

  const MnemonicState({
    required this.length,
    required this.words,
    this.passphrase = '',
    this.label = '',
    this.error,
    required this.config,
    this.focusedIndex = 0,
    this.focusNodes = const <FocusNode>[],
  });

  bool get isComplete => words.every((word) => word.isNotEmpty);
  String get currentWord =>
      focusedIndex < words.length ? words[focusedIndex] : '';
}
