import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../controllers/cadastro_morador_controller.dart';
import '../controllers/registro_entrega_controller.dart';
import '../models/entrega.dart';

class RegistroEntregaView extends StatefulWidget {
  const RegistroEntregaView({super.key});

  @override
  State<RegistroEntregaView> createState() => _RegistroEntregaViewState();
}

class _RegistroEntregaViewState extends State<RegistroEntregaView> {
  final _entregaController = RegistroEntregaController();
  final _moradorController = CadastroMoradorController();
  final _formKey = GlobalKey<FormState>();
  final _descricao = TextEditingController();
  final _quantidade = TextEditingController(text: '1');
  final _observacao = TextEditingController();
  String? _moradorId;
  DateTime _data = DateTime.now();

  @override
  void dispose() {
    _descricao.dispose();
    _quantidade.dispose();
    _observacao.dispose();
    super.dispose();
  }

  Future<void> _escolherData() async {
    final escolhida = await showDatePicker(
      context: context,
      initialDate: _data,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (escolhida != null) setState(() => _data = escolhida);
  }

  void _salvar() {
    if (!_formKey.currentState!.validate()) return;
    if (_moradorId == null) {
      _mensagem('Cadastre e selecione um morador.');
      return;
    }
    try {
      _entregaController.registrar(
        moradorId: _moradorId!,
        descricao: _descricao.text,
        quantidade: int.parse(_quantidade.text),
        dataEntrega: _data,
        observacao: _observacao.text,
      );
      _descricao.clear();
      _quantidade.text = '1';
      _observacao.clear();
      setState(() {});
      _mensagem('Entrega registrada com sucesso.');
    } catch (e) {
      _mensagem(e.toString().replaceFirst('Invalid argument(s): ', ''));
    }
  }

  void _mensagem(String texto) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texto)));
  }

  @override
  Widget build(BuildContext context) {
    final moradores = _moradorController.listar();
    final entregas = _entregaController.listar();
    return Scaffold(
      appBar: AppBar(title: const Text('Registro de entregas')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Nova entrega', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  DropdownButtonFormField<String>(
                    value: _moradorId,
                    decoration: const InputDecoration(labelText: 'Morador beneficiado'),
                    items: moradores.map((m) => DropdownMenuItem(value: m.id, child: Text(m.nome))).toList(),
                    onChanged: (v) => setState(() => _moradorId = v),
                    validator: (v) => v == null ? 'Selecione um morador' : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _descricao,
                    decoration: const InputDecoration(labelText: 'Item / benefício entregue'),
                    validator: (v) => v == null || v.trim().isEmpty ? 'Informe o item entregue' : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _quantidade,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Quantidade'),
                    validator: (v) {
                      final n = int.tryParse(v ?? '');
                      return n == null || n < 1 ? 'Informe uma quantidade válida' : null;
                    },
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: _escolherData,
                    icon: const Icon(Icons.calendar_month),
                    label: Text('Data: ${DateFormat('dd/MM/yyyy').format(_data)}'),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(controller: _observacao, decoration: const InputDecoration(labelText: 'Observações (opcional)'), maxLines: 2),
                  const SizedBox(height: 14),
                  ElevatedButton.icon(onPressed: _salvar, icon: const Icon(Icons.save), label: const Text('Registrar entrega')),
                ]),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text('Histórico de entregas (${entregas.length})', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          if (entregas.isEmpty)
            const Card(child: Padding(padding: EdgeInsets.all(20), child: Center(child: Text('Nenhuma entrega registrada.')))),
          ...entregas.map((e) => _EntregaCard(
            entrega: e,
            nomeMorador: _entregaController.buscarMorador(e.moradorId)?.nome ?? 'Morador não encontrado',
            onExcluir: () {
              _entregaController.excluir(e);
              setState(() {});
            },
          )),
        ],
      ),
    );
  }
}

class _EntregaCard extends StatelessWidget {
  final Entrega entrega;
  final String nomeMorador;
  final VoidCallback onExcluir;

  const _EntregaCard({required this.entrega, required this.nomeMorador, required this.onExcluir});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.volunteer_activism)),
        title: Text(entrega.descricao),
        subtitle: Text('$nomeMorador • Qtd.: ${entrega.quantidade}\n${DateFormat('dd/MM/yyyy').format(entrega.dataEntrega)}${entrega.observacao.isEmpty ? '' : '\n${entrega.observacao}'}'),
        isThreeLine: true,
        trailing: IconButton(
          tooltip: 'Excluir registro',
          icon: const Icon(Icons.delete_outline),
          onPressed: () => showDialog<void>(
            context: context,
            builder: (ctx) => AlertDialog(
              title: const Text('Excluir entrega?'),
              content: const Text('Essa ação não poderá ser desfeita.'),
              actions: [
                TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
                TextButton(onPressed: () { Navigator.pop(ctx); onExcluir(); }, child: const Text('Excluir')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
