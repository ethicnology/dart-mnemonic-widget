// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'state.dart';

class MnemonicStateMapper extends ClassMapperBase<MnemonicState> {
  MnemonicStateMapper._();

  static MnemonicStateMapper? _instance;
  static MnemonicStateMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = MnemonicStateMapper._());
      MnemonicConfigMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'MnemonicState';

  static bip39.MnemonicLength _$length(MnemonicState v) => v.length;
  static const Field<MnemonicState, bip39.MnemonicLength> _f$length = Field(
    'length',
    _$length,
  );
  static List<String> _$words(MnemonicState v) => v.words;
  static const Field<MnemonicState, List<String>> _f$words = Field(
    'words',
    _$words,
  );
  static String _$passphrase(MnemonicState v) => v.passphrase;
  static const Field<MnemonicState, String> _f$passphrase = Field(
    'passphrase',
    _$passphrase,
    opt: true,
    def: '',
  );
  static String _$label(MnemonicState v) => v.label;
  static const Field<MnemonicState, String> _f$label = Field(
    'label',
    _$label,
    opt: true,
    def: '',
  );
  static Exception? _$error(MnemonicState v) => v.error;
  static const Field<MnemonicState, Exception> _f$error = Field(
    'error',
    _$error,
    opt: true,
  );
  static MnemonicConfig _$config(MnemonicState v) => v.config;
  static const Field<MnemonicState, MnemonicConfig> _f$config = Field(
    'config',
    _$config,
  );
  static int _$focusedIndex(MnemonicState v) => v.focusedIndex;
  static const Field<MnemonicState, int> _f$focusedIndex = Field(
    'focusedIndex',
    _$focusedIndex,
    opt: true,
    def: 0,
  );
  static List<FocusNode> _$focusNodes(MnemonicState v) => v.focusNodes;
  static const Field<MnemonicState, List<FocusNode>> _f$focusNodes = Field(
    'focusNodes',
    _$focusNodes,
    opt: true,
    def: const <FocusNode>[],
  );
  static bool _$isComplete(MnemonicState v) => v.isComplete;
  static const Field<MnemonicState, bool> _f$isComplete = Field(
    'isComplete',
    _$isComplete,
    mode: FieldMode.member,
  );
  static String _$currentWord(MnemonicState v) => v.currentWord;
  static const Field<MnemonicState, String> _f$currentWord = Field(
    'currentWord',
    _$currentWord,
    mode: FieldMode.member,
  );

  @override
  final MappableFields<MnemonicState> fields = const {
    #length: _f$length,
    #words: _f$words,
    #passphrase: _f$passphrase,
    #label: _f$label,
    #error: _f$error,
    #config: _f$config,
    #focusedIndex: _f$focusedIndex,
    #focusNodes: _f$focusNodes,
    #isComplete: _f$isComplete,
    #currentWord: _f$currentWord,
  };

  static MnemonicState _instantiate(DecodingData data) {
    return MnemonicState(
      length: data.dec(_f$length),
      words: data.dec(_f$words),
      passphrase: data.dec(_f$passphrase),
      label: data.dec(_f$label),
      error: data.dec(_f$error),
      config: data.dec(_f$config),
      focusedIndex: data.dec(_f$focusedIndex),
      focusNodes: data.dec(_f$focusNodes),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static MnemonicState fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<MnemonicState>(map);
  }

  static MnemonicState fromJson(String json) {
    return ensureInitialized().decodeJson<MnemonicState>(json);
  }
}

mixin MnemonicStateMappable {
  String toJson() {
    return MnemonicStateMapper.ensureInitialized().encodeJson<MnemonicState>(
      this as MnemonicState,
    );
  }

  Map<String, dynamic> toMap() {
    return MnemonicStateMapper.ensureInitialized().encodeMap<MnemonicState>(
      this as MnemonicState,
    );
  }

  MnemonicStateCopyWith<MnemonicState, MnemonicState, MnemonicState>
  get copyWith => _MnemonicStateCopyWithImpl<MnemonicState, MnemonicState>(
    this as MnemonicState,
    $identity,
    $identity,
  );
  @override
  String toString() {
    return MnemonicStateMapper.ensureInitialized().stringifyValue(
      this as MnemonicState,
    );
  }

  @override
  bool operator ==(Object other) {
    return MnemonicStateMapper.ensureInitialized().equalsValue(
      this as MnemonicState,
      other,
    );
  }

  @override
  int get hashCode {
    return MnemonicStateMapper.ensureInitialized().hashValue(
      this as MnemonicState,
    );
  }
}

extension MnemonicStateValueCopy<$R, $Out>
    on ObjectCopyWith<$R, MnemonicState, $Out> {
  MnemonicStateCopyWith<$R, MnemonicState, $Out> get $asMnemonicState =>
      $base.as((v, t, t2) => _MnemonicStateCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class MnemonicStateCopyWith<$R, $In extends MnemonicState, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<$R, String, ObjectCopyWith<$R, String, String>> get words;
  MnemonicConfigCopyWith<$R, MnemonicConfig, MnemonicConfig> get config;
  ListCopyWith<$R, FocusNode, ObjectCopyWith<$R, FocusNode, FocusNode>>
  get focusNodes;
  $R call({
    bip39.MnemonicLength? length,
    List<String>? words,
    String? passphrase,
    String? label,
    Exception? error,
    MnemonicConfig? config,
    int? focusedIndex,
    List<FocusNode>? focusNodes,
  });
  MnemonicStateCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _MnemonicStateCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, MnemonicState, $Out>
    implements MnemonicStateCopyWith<$R, MnemonicState, $Out> {
  _MnemonicStateCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<MnemonicState> $mapper =
      MnemonicStateMapper.ensureInitialized();
  @override
  ListCopyWith<$R, String, ObjectCopyWith<$R, String, String>> get words =>
      ListCopyWith(
        $value.words,
        (v, t) => ObjectCopyWith(v, $identity, t),
        (v) => call(words: v),
      );
  @override
  MnemonicConfigCopyWith<$R, MnemonicConfig, MnemonicConfig> get config =>
      $value.config.copyWith.$chain((v) => call(config: v));
  @override
  ListCopyWith<$R, FocusNode, ObjectCopyWith<$R, FocusNode, FocusNode>>
  get focusNodes => ListCopyWith(
    $value.focusNodes,
    (v, t) => ObjectCopyWith(v, $identity, t),
    (v) => call(focusNodes: v),
  );
  @override
  $R call({
    bip39.MnemonicLength? length,
    List<String>? words,
    String? passphrase,
    String? label,
    Object? error = $none,
    MnemonicConfig? config,
    int? focusedIndex,
    List<FocusNode>? focusNodes,
  }) => $apply(
    FieldCopyWithData({
      if (length != null) #length: length,
      if (words != null) #words: words,
      if (passphrase != null) #passphrase: passphrase,
      if (label != null) #label: label,
      if (error != $none) #error: error,
      if (config != null) #config: config,
      if (focusedIndex != null) #focusedIndex: focusedIndex,
      if (focusNodes != null) #focusNodes: focusNodes,
    }),
  );
  @override
  MnemonicState $make(CopyWithData data) => MnemonicState(
    length: data.get(#length, or: $value.length),
    words: data.get(#words, or: $value.words),
    passphrase: data.get(#passphrase, or: $value.passphrase),
    label: data.get(#label, or: $value.label),
    error: data.get(#error, or: $value.error),
    config: data.get(#config, or: $value.config),
    focusedIndex: data.get(#focusedIndex, or: $value.focusedIndex),
    focusNodes: data.get(#focusNodes, or: $value.focusNodes),
  );

  @override
  MnemonicStateCopyWith<$R2, MnemonicState, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _MnemonicStateCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

