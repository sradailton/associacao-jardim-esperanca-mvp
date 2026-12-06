import 'package:realm/realm.dart' hide Uuid;
import 'package:uuid/uuid.dart';

import '../database/realm_config.dart';
import '../models/morador.dart';

class CadastroMoradorController {
  final Realm _realm;
  CadastroMoradorController({Realm? realm}) : _realm = realm ?? RealmConfig.instance;

  List<Morador> listar({bool incluirInativos = false}) {
    final moradores = _realm.all<Morador>().toList();
    final filtrados = incluirInativos
        ? moradores
        : moradores.where((morador) => morador.ativo).toList();
    filtrados.sort((a, b) => a.nome.toLowerCase().compareTo(b.nome.toLowerCase()));
    return filtrados;
  }

  Morador cadastrar({
    required String nome,
    required String documento,
    required String telefone,
    required String endereco,
  }) {
    _validar(nome, documento, telefone, endereco);
    final documentoNormalizado = documento.trim();
    final duplicado = _realm.all<Morador>().any(
      (m) => m.documento == documentoNormalizado,
    );
    if (duplicado) {
      throw ArgumentError('Já existe um morador cadastrado com esse documento.');
    }

    final morador = Morador(
      const Uuid().v4(),
      nome.trim(),
      documentoNormalizado,
      telefone.trim(),
      endereco.trim(),
      DateTime.now(),
      ativo: true,
    );
    _realm.write(() => _realm.add(morador));
    return morador;
  }

  void atualizar(
    Morador morador, {
    required String nome,
    required String documento,
    required String telefone,
    required String endereco,
  }) {
    _validar(nome, documento, telefone, endereco);
    final doc = documento.trim();
    final duplicado = _realm.all<Morador>().any(
      (m) => m.id != morador.id && m.documento == doc,
    );
    if (duplicado) {
      throw ArgumentError('Outro morador já utiliza esse documento.');
    }

    _realm.write(() {
      morador.nome = nome.trim();
      morador.documento = doc;
      morador.telefone = telefone.trim();
      morador.endereco = endereco.trim();
    });
  }

  void alterarSituacao(Morador morador, {required bool ativo}) {
    _realm.write(() => morador.ativo = ativo);
  }

  void _validar(String nome, String documento, String telefone, String endereco) {
    if (nome.trim().isEmpty) throw ArgumentError('Informe o nome do morador.');
    if (documento.trim().isEmpty) throw ArgumentError('Informe o CPF ou documento.');
    if (telefone.trim().isEmpty) throw ArgumentError('Informe o telefone.');
    if (endereco.trim().isEmpty) throw ArgumentError('Informe o endereço.');
  }
}
}
