import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bip39_mnemonic/bip39_mnemonic.dart' as bip39;

import 'config.dart';
import 'state.dart';
import 'exceptions.dart';

class MnemonicCubit extends Cubit<MnemonicState> {
  MnemonicCubit(MnemonicConfig config)
    : super(
        MnemonicState(
          length: config.initialLength,
          words: List<String>.filled(config.initialLength.words, ''),
          config: config,
        ),
      );

  void updateWord(int index, String word) {
    final newWords = List<String>.from(state.words);
    newWords[index] = word;

    emit(state.copyWith(words: newWords, error: null));
  }

  void updatePassphrase(String passphrase) {
    emit(state.copyWith(passphrase: passphrase, error: null));
  }

  void updateLabel(String label) {
    emit(state.copyWith(label: label, error: null));
  }

  void changeMnemonicLength(bip39.MnemonicLength newLength) {
    emit(
      state.copyWith(
        length: newLength,
        words: List<String>.filled(newLength.words, ''),
        error: null,
      ),
    );
  }

  Future<bip39.Mnemonic?> validateAndSubmit() async {
    if (!state.isComplete) {
      emit(state.copyWith(error: const EmptyMnemonicWordsError()));
      return null;
    }

    try {
      final mnemonic = bip39.Mnemonic.fromWords(
        words: state.words,
        language: state.config.language,
        passphrase: state.passphrase,
      );

      final result = bip39.Mnemonic.fromWords(
        words: mnemonic.words,
        passphrase: state.passphrase,
        language: state.config.language,
      );

      emit(state.copyWith(error: null));
      return result;
    } catch (e) {
      final error = MnemonicException(e.toString());

      if (e is bip39.MnemonicInvalidChecksumException) {
        // Clear the last word on checksum error
        final words = List<String>.from(state.words);
        words.last = '';
        emit(state.copyWith(words: words, error: e));
        return null;
      }

      emit(state.copyWith(error: error));
      return null;
    }
  }

  void clearError() => emit(state.copyWith(error: null));

  void reset() {
    emit(
      MnemonicState(
        length: state.config.initialLength,
        words: List<String>.filled(state.config.initialLength.words, ''),
        config: state.config,
      ),
    );
  }
}
