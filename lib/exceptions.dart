class MnemonicException implements Exception {
  final String message;

  const MnemonicException(this.message);

  @override
  String toString() => message;
}

class EmptyMnemonicWordsError extends MnemonicException {
  const EmptyMnemonicWordsError() : super('Enter all words of your mnemonic');
}
