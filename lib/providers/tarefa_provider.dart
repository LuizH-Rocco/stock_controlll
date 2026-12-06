import 'package:flutter/material.dart';
import '../models/tarefa.dart';
import '../services/storage_service.dart';
import '../services/frase_service.dart';

class TarefaProvider extends ChangeNotifier {
  final StorageService _storage = StorageService();
  final FraseService _fraseService = FraseService();

  List<Tarefa> tarefas = [];
  String frase = 'Carregando frase...';

  TarefaProvider() {
    _iniciar();
  }

  Future<void> _iniciar() async {
    tarefas = await _storage.carregar();
    notifyListeners();
    await atualizarFrase();
  }

  Future<void> atualizarFrase() async {
    frase = await _fraseService.buscarFrase();
    notifyListeners();
  }

  Future<void> adicionar(Tarefa t) async {
    tarefas.add(t);
    await _storage.salvar(tarefas);
    notifyListeners();
  }

  Future<void> editar(Tarefa t) async {
    final i = tarefas.indexWhere((x) => x.id == t.id);
    if (i != -1) tarefas[i] = t;
    await _storage.salvar(tarefas);
    notifyListeners();
  }

  Future<void> alternar(Tarefa t) async {
    t.concluida = !t.concluida;
    await _storage.salvar(tarefas);
    notifyListeners();
  }

  Future<void> remover(Tarefa t) async {
    tarefas.removeWhere((x) => x.id == t.id);
    await _storage.salvar(tarefas);
    notifyListeners();
  }
}