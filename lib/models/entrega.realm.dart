// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'entrega.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
class Entrega extends _Entrega with RealmEntity, RealmObjectBase, RealmObject {
  static var _defaultsSet = false;

  Entrega(
    String id,
    String moradorId,
    String descricao,
    DateTime dataEntrega, {
    int quantidade = 1,
    String observacao = '',
  }) {
    if (!_defaultsSet) {
      _defaultsSet = RealmObjectBase.setDefaults<Entrega>({
        'quantidade': 1,
        'observacao': '',
      });
    }
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'moradorId', moradorId);
    RealmObjectBase.set(this, 'descricao', descricao);
    RealmObjectBase.set(this, 'quantidade', quantidade);
    RealmObjectBase.set(this, 'dataEntrega', dataEntrega);
    RealmObjectBase.set(this, 'observacao', observacao);
  }

  Entrega._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get moradorId =>
      RealmObjectBase.get<String>(this, 'moradorId') as String;
  @override
  set moradorId(String value) => RealmObjectBase.set(this, 'moradorId', value);

  @override
  String get descricao =>
      RealmObjectBase.get<String>(this, 'descricao') as String;
  @override
  set descricao(String value) => RealmObjectBase.set(this, 'descricao', value);

  @override
  int get quantidade => RealmObjectBase.get<int>(this, 'quantidade') as int;
  @override
  set quantidade(int value) => RealmObjectBase.set(this, 'quantidade', value);

  @override
  DateTime get dataEntrega =>
      RealmObjectBase.get<DateTime>(this, 'dataEntrega') as DateTime;
  @override
  set dataEntrega(DateTime value) =>
      RealmObjectBase.set(this, 'dataEntrega', value);

  @override
  String get observacao =>
      RealmObjectBase.get<String>(this, 'observacao') as String;
  @override
  set observacao(String value) =>
      RealmObjectBase.set(this, 'observacao', value);

  @override
  Stream<RealmObjectChanges<Entrega>> get changes =>
      RealmObjectBase.getChanges<Entrega>(this);

  @override
  Stream<RealmObjectChanges<Entrega>> changesFor([List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<Entrega>(this, keyPaths);

  @override
  Entrega freeze() => RealmObjectBase.freezeObject<Entrega>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'moradorId': moradorId.toEJson(),
      'descricao': descricao.toEJson(),
      'quantidade': quantidade.toEJson(),
      'dataEntrega': dataEntrega.toEJson(),
      'observacao': observacao.toEJson(),
    };
  }

  static EJsonValue _toEJson(Entrega value) => value.toEJson();
  static Entrega _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'moradorId': EJsonValue moradorId,
        'descricao': EJsonValue descricao,
        'dataEntrega': EJsonValue dataEntrega,
      } =>
        Entrega(
          fromEJson(id),
          fromEJson(moradorId),
          fromEJson(descricao),
          fromEJson(dataEntrega),
          quantidade: fromEJson(ejson['quantidade'], defaultValue: 1),
          observacao: fromEJson(ejson['observacao'], defaultValue: ''),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(Entrega._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(ObjectType.realmObject, Entrega, 'Entrega', [
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('moradorId', RealmPropertyType.string),
      SchemaProperty('descricao', RealmPropertyType.string),
      SchemaProperty('quantidade', RealmPropertyType.int),
      SchemaProperty('dataEntrega', RealmPropertyType.timestamp),
      SchemaProperty('observacao', RealmPropertyType.string),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
