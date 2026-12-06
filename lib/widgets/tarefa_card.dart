import 'dart:io';
import 'package:flutter/material.dart';
import '../models/tarefa.dart';

class TarefaCard extends StatelessWidget {
  final Tarefa tarefa;
  final VoidCallback onToggle;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const TarefaCard({
    super.key,
    required this.tarefa,
    required this.onToggle,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        onTap: onTap,
        leading: tarefa.fotoPath != null && File(tarefa.fotoPath!).existsSync()
            ? ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.file(File(tarefa.fotoPath!),
                    width: 50, height: 50, fit: BoxFit.cover),
              )
            : Checkbox(value: tarefa.concluida, onChanged: (_) => onToggle()),
        title: Text(
          tarefa.titulo,
          style: TextStyle(
            decoration: tarefa.concluida ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: tarefa.descricao.isEmpty ? null : Text(tarefa.descricao),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (tarefa.fotoPath != null)
              Checkbox(
                  value: tarefa.concluida, onChanged: (_) => onToggle()),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}