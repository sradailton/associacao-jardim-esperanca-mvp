import 'package:realm/realm.dart';

part 'morador.realm.dart';

@RealmModel()
class _Morador {
  @PrimaryKey()
  late String id;

  late String nome;
  late String documento;
  late String telefone;
  late String endereco;
  late DateTime dataCadastro;

  bool ativo = true;
}
