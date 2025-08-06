// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'config.dart';

class MnemonicConfigMapper extends ClassMapperBase<bip39.MnemonicConfig> {
  MnemonicConfigMapper._();

  static MnemonicConfigMapper? _instance;
  static MnemonicConfigMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = MnemonicConfigMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'MnemonicConfig';

  static bip39.Language _$language(bip39.MnemonicConfig v) => v.language;
  static const Field<bip39.MnemonicConfig, bip39.Language> _f$language = Field(
    'language',
    _$language,
    opt: true,
    def: bip39.Language.english,
  );
  static bip39.MnemonicLength _$initialLength(bip39.MnemonicConfig v) =>
      v.initialLength;
  static const Field<bip39.MnemonicConfig, bip39.MnemonicLength>
  _f$initialLength = Field('initialLength', _$initialLength);
  static bool _$allowPassphrase(bip39.MnemonicConfig v) => v.allowPassphrase;
  static const Field<bip39.MnemonicConfig, bool> _f$allowPassphrase = Field(
    'allowPassphrase',
    _$allowPassphrase,
    opt: true,
    def: true,
  );
  static bool _$allowMultipleMnemonicLength(bip39.MnemonicConfig v) =>
      v.allowMultipleMnemonicLength;
  static const Field<bip39.MnemonicConfig, bool>
  _f$allowMultipleMnemonicLength = Field(
    'allowMultipleMnemonicLength',
    _$allowMultipleMnemonicLength,
    opt: true,
    def: true,
  );
  static bool _$allowAutoFillWords(bip39.MnemonicConfig v) =>
      v.allowAutoFillWords;
  static const Field<bip39.MnemonicConfig, bool> _f$allowAutoFillWords = Field(
    'allowAutoFillWords',
    _$allowAutoFillWords,
    opt: true,
    def: true,
  );
  static String _$submitLabel(bip39.MnemonicConfig v) => v.submitLabel;
  static const Field<bip39.MnemonicConfig, String> _f$submitLabel = Field(
    'submitLabel',
    _$submitLabel,
    opt: true,
    def: 'Submit',
  );

  @override
  final MappableFields<bip39.MnemonicConfig> fields = const {
    #language: _f$language,
    #initialLength: _f$initialLength,
    #allowPassphrase: _f$allowPassphrase,
    #allowMultipleMnemonicLength: _f$allowMultipleMnemonicLength,
    #allowAutoFillWords: _f$allowAutoFillWords,
    #submitLabel: _f$submitLabel,
  };

  static bip39.MnemonicConfig _instantiate(DecodingData data) {
    return bip39.MnemonicConfig(
      language: data.dec(_f$language),
      initialLength: data.dec(_f$initialLength),
      allowPassphrase: data.dec(_f$allowPassphrase),
      allowMultipleMnemonicLength: data.dec(_f$allowMultipleMnemonicLength),
      allowAutoFillWords: data.dec(_f$allowAutoFillWords),
      submitLabel: data.dec(_f$submitLabel),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static bip39.MnemonicConfig fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<bip39.MnemonicConfig>(map);
  }

  static bip39.MnemonicConfig fromJson(String json) {
    return ensureInitialized().decodeJson<bip39.MnemonicConfig>(json);
  }
}

mixin MnemonicConfigMappable {
  String toJson() {
    return MnemonicConfigMapper.ensureInitialized()
        .encodeJson<bip39.MnemonicConfig>(this as bip39.MnemonicConfig);
  }

  Map<String, dynamic> toMap() {
    return MnemonicConfigMapper.ensureInitialized()
        .encodeMap<bip39.MnemonicConfig>(this as bip39.MnemonicConfig);
  }

  MnemonicConfigCopyWith<
    bip39.MnemonicConfig,
    bip39.MnemonicConfig,
    bip39.MnemonicConfig
  >
  get copyWith =>
      _MnemonicConfigCopyWithImpl<bip39.MnemonicConfig, bip39.MnemonicConfig>(
        this as bip39.MnemonicConfig,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return MnemonicConfigMapper.ensureInitialized().stringifyValue(
      this as bip39.MnemonicConfig,
    );
  }

  @override
  bool operator ==(Object other) {
    return MnemonicConfigMapper.ensureInitialized().equalsValue(
      this as bip39.MnemonicConfig,
      other,
    );
  }

  @override
  int get hashCode {
    return MnemonicConfigMapper.ensureInitialized().hashValue(
      this as bip39.MnemonicConfig,
    );
  }
}

extension MnemonicConfigValueCopy<$R, $Out>
    on ObjectCopyWith<$R, bip39.MnemonicConfig, $Out> {
  MnemonicConfigCopyWith<$R, bip39.MnemonicConfig, $Out>
  get $asMnemonicConfig =>
      $base.as((v, t, t2) => _MnemonicConfigCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class MnemonicConfigCopyWith<
  $R,
  $In extends bip39.MnemonicConfig,
  $Out
>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    bip39.Language? language,
    bip39.MnemonicLength? initialLength,
    bool? allowPassphrase,
    bool? allowMultipleMnemonicLength,
    bool? allowAutoFillWords,
    String? submitLabel,
  });
  MnemonicConfigCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _MnemonicConfigCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, bip39.MnemonicConfig, $Out>
    implements MnemonicConfigCopyWith<$R, bip39.MnemonicConfig, $Out> {
  _MnemonicConfigCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<bip39.MnemonicConfig> $mapper =
      MnemonicConfigMapper.ensureInitialized();
  @override
  $R call({
    bip39.Language? language,
    bip39.MnemonicLength? initialLength,
    bool? allowPassphrase,
    bool? allowMultipleMnemonicLength,
    bool? allowAutoFillWords,
    String? submitLabel,
  }) => $apply(
    FieldCopyWithData({
      if (language != null) #language: language,
      if (initialLength != null) #initialLength: initialLength,
      if (allowPassphrase != null) #allowPassphrase: allowPassphrase,
      if (allowMultipleMnemonicLength != null)
        #allowMultipleMnemonicLength: allowMultipleMnemonicLength,
      if (allowAutoFillWords != null) #allowAutoFillWords: allowAutoFillWords,
      if (submitLabel != null) #submitLabel: submitLabel,
    }),
  );
  @override
  bip39.MnemonicConfig $make(CopyWithData data) => bip39.MnemonicConfig(
    language: data.get(#language, or: $value.language),
    initialLength: data.get(#initialLength, or: $value.initialLength),
    allowPassphrase: data.get(#allowPassphrase, or: $value.allowPassphrase),
    allowMultipleMnemonicLength: data.get(
      #allowMultipleMnemonicLength,
      or: $value.allowMultipleMnemonicLength,
    ),
    allowAutoFillWords: data.get(
      #allowAutoFillWords,
      or: $value.allowAutoFillWords,
    ),
    submitLabel: data.get(#submitLabel, or: $value.submitLabel),
  );

  @override
  MnemonicConfigCopyWith<$R2, bip39.MnemonicConfig, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _MnemonicConfigCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

