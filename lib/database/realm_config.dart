import 'package:realm/realm.dart';
import '../models/morador.dart';
import '../models/entrega.dart';

class RealmConfig {
  RealmConfig._();

  static Realm? _instance;

  static Realm get instance {
    final realm = _instance;
    if (realm == null) {
      throw StateError('Banco de dados ainda não inicializado.');
    }
    return realm;
  }

  static void initialize() {
    if (_instance != null) return;
    final config = Configuration.local(
      [Morador.schema, Entrega.schema],
      schemaVersion: 1,
    );
    _instance = Realm(config);
  }

  static void close() {
    _instance?.close();
    _instance = null;
  }
}
