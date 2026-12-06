// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'morador.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
class Morador extends _Morador with RealmEntity, RealmObjectBase, RealmObject {
  static var _defaultsSet = false;

  Morador(
    String id,
    String nome,
    String documento,
    String telefone,
    String endereco,
    DateTime dataCadastro, {
    bool ativo = true,
  }) {
    if (!_defaultsSet) {
      _defaultsSet = RealmObjectBase.setDefaults<Morador>({
        'ativo': true,
      });
    }
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'nome', nome);
    RealmObjectBase.set(this, 'documento', documento);
    RealmObjectBase.set(this, 'telefone', telefone);
    RealmObjectBase.set(this, 'endereco', endereco);
    RealmObjectBase.set(this, 'dataCadastro', dataCadastro);
    RealmObjectBase.set(this, 'ativo', ativo);
  }

  Morador._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get nome => RealmObjectBase.get<String>(this, 'nome') as String;
  @override
  set nome(String value) => RealmObjectBase.set(this, 'nome', value);

  @override
  String get documento =>
      RealmObjectBase.get<String>(this, 'documento') as String;
  @override
  set documento(String value) => RealmObjectBase.set(this, 'documento', value);

  @override
  String get telefone =>
      RealmObjectBase.get<String>(this, 'telefone') as String;
  @override
  set telefone(String value) => RealmObjectBase.set(this, 'telefone', value);

  @override
  String get endereco =>
      RealmObjectBase.get<String>(this, 'endereco') as String;
  @override
  set endereco(String value) => RealmObjectBase.set(this, 'endereco', value);

  @override
  DateTime get dataCadastro =>
      RealmObjectBase.get<DateTime>(this, 'dataCadastro') as DateTime;
  @override
  set dataCadastro(DateTime value) =>
      RealmObjectBase.set(this, 'dataCadastro', value);

  @override
  bool get ativo => RealmObjectBase.get<bool>(this, 'ativo') as bool;
  @override
  set ativo(bool value) => RealmObjectBase.set(this, 'ativo', value);

  @override
  Stream<RealmObjectChanges<Morador>> get changes =>
      RealmObjectBase.getChanges<Morador>(this);

  @override
  Stream<RealmObjectChanges<Morador>> changesFor([List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<Morador>(this, keyPaths);

  @override
  Morador freeze() => RealmObjectBase.freezeObject<Morador>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'nome': nome.toEJson(),
      'documento': documento.toEJson(),
      'telefone': telefone.toEJson(),
      'endereco': endereco.toEJson(),
      'dataCadastro': dataCadastro.toEJson(),
      'ativo': ativo.toEJson(),
    };
  }

  static EJsonValue _toEJson(Morador value) => value.toEJson();
  static Morador _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'nome': EJsonValue nome,
        'documento': EJsonValue documento,
        'telefone': EJsonValue telefone,
        'endereco': EJsonValue endereco,
        'dataCadastro': EJsonValue dataCadastro,
      } =>
        Morador(
          fromEJson(id),
          fromEJson(nome),
          fromEJson(documento),
          fromEJson(telefone),
          fromEJson(endereco),
          fromEJson(dataCadastro),
          ativo: fromEJson(ejson['ativo'], defaultValue: true),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(Morador._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(ObjectType.realmObject, Morador, 'Morador', [
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('nome', RealmPropertyType.string),
      SchemaProperty('documento', RealmPropertyType.string),
      SchemaProperty('telefone', RealmPropertyType.string),
      SchemaProperty('endereco', RealmPropertyType.string),
      SchemaProperty('dataCadastro', RealmPropertyType.timestamp),
      SchemaProperty('ativo', RealmPropertyType.bool),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
