import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/tarefa_provider.dart';
import '../widgets/tarefa_card.dart';
import 'form_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _confirmarExclusao(
      BuildContext context, TarefaProvider provider, tarefa) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Excluir tarefa'),
        content: Text('Deseja excluir "${tarefa.titulo}"?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar')),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Excluir')),
        ],
      ),
    );
    if (ok == true) {
      await provider.remover(tarefa);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tarefa excluída')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TarefaProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Minhas Tarefas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Nova frase',
            onPressed: provider.atualizarFrase,
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '💡 ${provider.frase}',
              style: const TextStyle(fontStyle: FontStyle.italic),
            ),
          ),
          Expanded(
            child: provider.tarefas.isEmpty
                ? const Center(child: Text('Nenhuma tarefa cadastrada'))
                : ListView.builder(
                    itemCount: provider.tarefas.length,
                    itemBuilder: (_, i) {
                      final t = provider.tarefas[i];
                      return TarefaCard(
                        tarefa: t,
                        onToggle: () => provider.alternar(t),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => FormScreen(tarefa: t)),
                        ),
                        onDelete: () =>
                            _confirmarExclusao(context, provider, t),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const FormScreen()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}