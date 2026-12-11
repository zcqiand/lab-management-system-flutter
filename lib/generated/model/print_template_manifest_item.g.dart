// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'print_template_manifest_item.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PrintTemplateManifestItem extends PrintTemplateManifestItem {
  @override
  final String code;
  @override
  final String fileName;
  @override
  final String name;
  @override
  final int version;

  factory _$PrintTemplateManifestItem([
    void Function(PrintTemplateManifestItemBuilder)? updates,
  ]) => (PrintTemplateManifestItemBuilder()..update(updates))._build();

  _$PrintTemplateManifestItem._({
    required this.code,
    required this.fileName,
    required this.name,
    required this.version,
  }) : super._();
  @override
  PrintTemplateManifestItem rebuild(
    void Function(PrintTemplateManifestItemBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PrintTemplateManifestItemBuilder toBuilder() =>
      PrintTemplateManifestItemBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PrintTemplateManifestItem &&
        code == other.code &&
        fileName == other.fileName &&
        name == other.name &&
        version == other.version;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, fileName.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PrintTemplateManifestItem')
          ..add('code', code)
          ..add('fileName', fileName)
          ..add('name', name)
          ..add('version', version))
        .toString();
  }
}

class PrintTemplateManifestItemBuilder
    implements
        Builder<PrintTemplateManifestItem, PrintTemplateManifestItemBuilder> {
  _$PrintTemplateManifestItem? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _fileName;
  String? get fileName => _$this._fileName;
  set fileName(String? fileName) => _$this._fileName = fileName;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  PrintTemplateManifestItemBuilder() {
    PrintTemplateManifestItem._defaults(this);
  }

  PrintTemplateManifestItemBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _fileName = $v.fileName;
      _name = $v.name;
      _version = $v.version;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PrintTemplateManifestItem other) {
    _$v = other as _$PrintTemplateManifestItem;
  }

  @override
  void update(void Function(PrintTemplateManifestItemBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PrintTemplateManifestItem build() => _build();

  _$PrintTemplateManifestItem _build() {
    final _$result =
        _$v ??
        _$PrintTemplateManifestItem._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'PrintTemplateManifestItem',
            'code',
          ),
          fileName: BuiltValueNullFieldError.checkNotNull(
            fileName,
            r'PrintTemplateManifestItem',
            'fileName',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'PrintTemplateManifestItem',
            'name',
          ),
          version: BuiltValueNullFieldError.checkNotNull(
            version,
            r'PrintTemplateManifestItem',
            'version',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
