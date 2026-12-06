import 'package:realm/realm.dart' hide Uuid;
import 'package:uuid/uuid.dart';

import '../database/realm_config.dart';
import '../models/entrega.dart';
import '../models/morador.dart';

class RegistroEntregaController {
  final Realm _realm;
  RegistroEntregaController({Realm? realm}) : _realm = realm ?? RealmConfig.instance;

  List<Entrega> listar() {
    final entregas = _realm.all<Entrega>().toList();
    entregas.sort((a, b) => b.dataEntrega.compareTo(a.dataEntrega));
    return entregas;
  }

  Entrega registrar({
    required String moradorId,
    required String descricao,
    required int quantidade,
    required DateTime dataEntrega,
    String observacao = '',
  }) {
    if (_realm.find<Morador>(moradorId) == null) {
      throw ArgumentError('Selecione um morador cadastrado.');
    }
    if (descricao.trim().isEmpty) throw ArgumentError('Informe o item entregue.');
    if (quantidade < 1) throw ArgumentError('A quantidade deve ser maior que zero.');

    final entrega = Entrega(
      const Uuid().v4(),
      moradorId,
      descricao.trim(),
      dataEntrega,
      quantidade: quantidade,
      observacao: observacao.trim(),
    );
    _realm.write(() => _realm.add(entrega));
    return entrega;
  }

  void excluir(Entrega entrega) {
    _realm.write(() => _realm.delete(entrega));
  }

  Morador? buscarMorador(String id) => _realm.find<Morador>(id);
}