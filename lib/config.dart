import 'package:mnemonic_widget/mnemonic_widget.dart' as bip39;

import 'package:dart_mappable/dart_mappable.dart';

part 'config.mapper.dart';

@MappableClass()
class MnemonicConfig with MnemonicConfigMappable {
  final bip39.Language language;
  final bip39.MnemonicLength initialLength;
  final bool allowPassphrase;
  final bool allowMultipleMnemonicLength;
  final bool allowAutoFillWords;
  final String submitLabel;

  const MnemonicConfig({
    this.language = bip39.Language.english,
    required this.initialLength,
    this.allowPassphrase = true,
    this.allowMultipleMnemonicLength = true,
    this.allowAutoFillWords = true,
    this.submitLabel = 'Submit',
  });
}
