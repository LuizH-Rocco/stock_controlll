import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../models/tarefa.dart';
import '../providers/tarefa_provider.dart';

class FormScreen extends StatefulWidget {
  final Tarefa? tarefa;
  const FormScreen({super.key, this.tarefa});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titulo;
  late TextEditingController _descricao;
  String? _fotoPath;

  @override
  void initState() {
    super.initState();
    _titulo = TextEditingController(text: widget.tarefa?.titulo ?? '');
    _descricao = TextEditingController(text: widget.tarefa?.descricao ?? '');
    _fotoPath = widget.tarefa?.fotoPath;
  }

  Future<void> _tirarFoto() async {
    final picker = ImagePicker();
    final foto = await picker.pickImage(source: ImageSource.camera);
    if (foto != null) setState(() => _fotoPath = foto.path);
  }

  Future<void> _salvar() async {
    if (!_formKey.currentState!.validate()) return;
    final provider = context.read<TarefaProvider>();

    if (widget.tarefa == null) {
      await provider.adicionar(Tarefa(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        titulo: _titulo.text,
        descricao: _descricao.text,
        fotoPath: _fotoPath,
      ));
    } else {
      final t = widget.tarefa!;
      t.titulo = _titulo.text;
      t.descricao = _descricao.text;
      t.fotoPath = _fotoPath;
      await provider.editar(t);
    }

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Tarefa salva com sucesso!')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.tarefa == null ? 'Nova Tarefa' : 'Editar Tarefa'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titulo,
                decoration: const InputDecoration(
                  labelText: 'Título',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Informe o título' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descricao,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Descrição',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              if (_fotoPath != null && File(_fotoPath!).existsSync())
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(File(_fotoPath!), height: 200),
                ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _tirarFoto,
                icon: const Icon(Icons.camera_alt),
                label: const Text('Tirar foto'),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _salvar,
                  child: const Text('Salvar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}