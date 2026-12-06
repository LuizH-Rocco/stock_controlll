import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/tarefa.dart';

class StorageService {
  static const _chave = 'tarefas';

  Future<List<Tarefa>> carregar() async {
    final prefs = await SharedPreferences.getInstance();
    final texto = prefs.getString(_chave);
    if (texto == null) return [];
    final lista = jsonDecode(texto) as List;
    return lista.map((e) => Tarefa.fromMap(e)).toList();
  }

  Future<void> salvar(List<Tarefa> tarefas) async {
    final prefs = await SharedPreferences.getInstance();
    final texto = jsonEncode(tarefas.map((t) => t.toMap()).toList());
    await prefs.setString(_chave, texto);
  }
}