import 'package:realm/realm.dart';

part 'entrega.realm.dart';

@RealmModel()
class _Entrega {
  @PrimaryKey()
  late String id;

  late String moradorId;
  late String descricao;
  int quantidade = 1;
  late DateTime dataEntrega;
  String observacao = '';
}
//classe Entrega com referência ao Morador//