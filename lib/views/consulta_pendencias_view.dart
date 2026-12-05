import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../controllers/cadastro_morador_controller.dart';
import '../controllers/registro_entrega_controller.dart';

class ConsultaPendenciasView extends StatefulWidget {
  const ConsultaPendenciasView({super.key});

  @override
  State<ConsultaPendenciasView> createState() => _ConsultaPendenciasViewState();
}

class _ConsultaPendenciasViewState extends State<ConsultaPendenciasView> {
  final _moradorController = CadastroMoradorController();
  final _entregaController = RegistroEntregaController();

  @override
  Widget build(BuildContext context) {
    final moradores = _moradorController.listar();
    final entregas = _entregaController.listar();
    final idsComEntrega = entregas.map((e) => e.moradorId).toSet();
    final pendentes = moradores.where((m) => !idsComEntrega.contains(m.id)).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Consulta de pendências')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Acompanhamento', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text('Nesta versão, pendência significa morador ativo sem nenhuma entrega registrada.'),
          const SizedBox(height: 16),
          Row(children: [
            Expanded(child: _ResumoCard(titulo: 'Moradores ativos', valor: moradores.length.toString(), icone: Icons.people_alt)),
            const SizedBox(width: 10),
            Expanded(child: _ResumoCard(titulo: 'Pendências', valor: pendentes.length.toString(), icone: Icons.assignment_late_outlined)),
          ]),
          const SizedBox(height: 18),
          Text('Moradores sem entrega (${pendentes.length})', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          if (pendentes.isEmpty)
            const Card(child: Padding(padding: EdgeInsets.all(22), child: Center(child: Text('Nenhuma pendência encontrada.')))),
          ...pendentes.map((m) => Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person_outline)),
              title: Text(m.nome),
              subtitle: Text('${m.telefone}\n${m.endereco}\nCadastro: ${DateFormat('dd/MM/yyyy').format(m.dataCadastro)}'),
              isThreeLine: true,
              trailing: const Icon(Icons.warning_amber_rounded, color: Colors.orange),
            ),
          )),
        ],
      ),
    );
  }
}

class _ResumoCard extends StatelessWidget {
  final String titulo;
  final String valor;
  final IconData icone;

  const _ResumoCard({required this.titulo, required this.valor, required this.icone});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icone, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 10),
          Text(valor, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
          Text(titulo),
        ]),
      ),
    );
  }
}
