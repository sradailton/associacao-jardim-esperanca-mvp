import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../controllers/cadastro_morador_controller.dart';
import '../models/morador.dart';

class CadastroMoradorView extends StatefulWidget {
  const CadastroMoradorView({super.key});

  @override
  State<CadastroMoradorView> createState() => _CadastroMoradorViewState();
}

class _CadastroMoradorViewState extends State<CadastroMoradorView> {
  final _controller = CadastroMoradorController();
  final _formKey = GlobalKey<FormState>();
  final _nome = TextEditingController();
  final _documento = TextEditingController();
  final _telefone = TextEditingController();
  final _endereco = TextEditingController();
  bool _mostrarInativos = false;

  @override
  void dispose() {
    _nome.dispose();
    _documento.dispose();
    _telefone.dispose();
    _endereco.dispose();
    super.dispose();
  }

  void _limpar() {
    _nome.clear();
    _documento.clear();
    _telefone.clear();
    _endereco.clear();
  }

  Future<void> _salvar() async {
    if (!_formKey.currentState!.validate()) return;
    try {
      _controller.cadastrar(
        nome: _nome.text,
        documento: _documento.text,
        telefone: _telefone.text,
        endereco: _endereco.text,
      );
      _limpar();
      setState(() {});
      _mensagem('Morador cadastrado com sucesso.');
    } catch (e) {
      _mensagem(e.toString().replaceFirst('Invalid argument(s): ', ''));
    }
  }

  Future<void> _editar(Morador morador) async {
    _nome.text = morador.nome;
    _documento.text = morador.documento;
    _telefone.text = morador.telefone;
    _endereco.text = morador.endereco;

    final editFormKey = GlobalKey<FormState>();
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Editar morador'),
        content: Form(
          key: editFormKey,
          child: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              _campo(_nome, 'Nome completo'),
              const SizedBox(height: 10),
              _campo(_documento, 'CPF ou documento'),
              const SizedBox(height: 10),
              _campo(_telefone, 'Telefone'),
              const SizedBox(height: 10),
              _campo(_endereco, 'Endereço'),
            ]),
          ),
        ),
        actions: [
          TextButton(onPressed: () { Navigator.pop(dialogContext); _limpar(); }, child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () {
              if (!editFormKey.currentState!.validate()) return;
              try {
                _controller.atualizar(
                  morador,
                  nome: _nome.text,
                  documento: _documento.text,
                  telefone: _telefone.text,
                  endereco: _endereco.text,
                );
                Navigator.pop(dialogContext);
                _limpar();
                setState(() {});
                _mensagem('Cadastro atualizado.');
              } catch (e) {
                _mensagem(e.toString().replaceFirst('Invalid argument(s): ', ''));
              }
            },
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
    _limpar();
  }

  Widget _campo(TextEditingController controller, String label) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(labelText: label),
      validator: (value) => (value == null || value.trim().isEmpty) ? 'Campo obrigatório' : null,
    );
  }

  void _mensagem(String texto) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texto)));
  }

  @override
  Widget build(BuildContext context) {
    final moradores = _controller.listar(incluirInativos: _mostrarInativos);
    return Scaffold(
      appBar: AppBar(title: const Text('Associação Jardim Esperança')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Cadastro de moradores', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text('Registre e mantenha atualizados os dados das famílias atendidas.'),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  _campo(_nome, 'Nome completo'),
                  const SizedBox(height: 10),
                  _campo(_documento, 'CPF ou documento'),
                  const SizedBox(height: 10),
                  _campo(_telefone, 'Telefone'),
                  const SizedBox(height: 10),
                  _campo(_endereco, 'Endereço'),
                  const SizedBox(height: 14),
                  ElevatedButton.icon(onPressed: _salvar, icon: const Icon(Icons.person_add_alt_1), label: const Text('Cadastrar morador')),
                ]),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Row(children: [
            Expanded(child: Text('Moradores cadastrados (${moradores.length})', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold))),
            const Text('Incluir inativos'),
            Switch(value: _mostrarInativos, onChanged: (v) => setState(() => _mostrarInativos = v)),
          ]),
          if (moradores.isEmpty)
            const Card(child: Padding(padding: EdgeInsets.all(20), child: Center(child: Text('Nenhum morador cadastrado.')))),
          ...moradores.map((m) => Card(
            child: ListTile(
              leading: CircleAvatar(child: Text(m.nome.isEmpty ? '?' : m.nome[0].toUpperCase())),
              title: Text(m.nome),
              subtitle: Text('${m.documento} • ${m.telefone}\n${m.endereco}\nCadastro: ${DateFormat('dd/MM/yyyy').format(m.dataCadastro)}'),
              isThreeLine: true,
              trailing: PopupMenuButton<String>(
                onSelected: (acao) {
                  if (acao == 'editar') _editar(m);
                  if (acao == 'situacao') {
                    _controller.alterarSituacao(m, ativo: !m.ativo);
                    setState(() {});
                  }
                },
                itemBuilder: (_) => [
                  const PopupMenuItem(value: 'editar', child: Text('Editar')),
                  PopupMenuItem(value: 'situacao', child: Text(m.ativo ? 'Inativar' : 'Reativar')),
                ],
              ),
            ),
          )),
        ],
      ),
    );
  }
}
