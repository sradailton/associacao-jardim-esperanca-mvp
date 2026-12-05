import 'package:flutter_test/flutter_test.dart';
import 'package:realm/realm.dart';

import 'package:mvp_associacao_jardim_esperanca/controllers/registro_entrega_controller.dart';
import 'package:mvp_associacao_jardim_esperanca/models/entrega.dart';
import 'package:mvp_associacao_jardim_esperanca/models/morador.dart';

void main() {
  late Realm realm;
  late RegistroEntregaController controller;
  late Morador morador;

  setUp(() {
    realm = Realm(Configuration.inMemory([Morador.schema, Entrega.schema]));
    controller = RegistroEntregaController(realm: realm);
    morador = Morador(
      'morador-teste',
      'Maria da Silva',
      '00000000000',
      '(87) 99999-0000',
      'Rua A, 10',
      DateTime(2026, 1, 1),
    );
    realm.write(() => realm.add(morador));
  });

  tearDown(() => realm.close());

  test('registra uma entrega para morador existente', () {
    final entrega = controller.registrar(
      moradorId: morador.id,
      descricao: 'Cesta básica',
      quantidade: 1,
      dataEntrega: DateTime(2026, 2, 10),
    );

    expect(entrega.descricao, 'Cesta básica');
    expect(controller.listar(), hasLength(1));
  });

  test('não registra entrega para morador inexistente', () {
    expect(
      () => controller.registrar(
        moradorId: 'nao-existe',
        descricao: 'Cesta básica',
        quantidade: 1,
        dataEntrega: DateTime(2026, 2, 10),
      ),
      throwsArgumentError,
    );
  });

  test('não aceita quantidade menor que um', () {
    expect(
      () => controller.registrar(
        moradorId: morador.id,
        descricao: 'Cesta básica',
        quantidade: 0,
        dataEntrega: DateTime(2026, 2, 10),
      ),
      throwsArgumentError,
    );
  });
}
