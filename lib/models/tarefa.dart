class Tarefa {
  String id;
  String titulo;
  String descricao;
  String? fotoPath;
  bool concluida;

  Tarefa({
    required this.id,
    required this.titulo,
    this.descricao = '',
    this.fotoPath,
    this.concluida = false,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'titulo': titulo,
        'descricao': descricao,
        'fotoPath': fotoPath,
        'concluida': concluida,
      };

  factory Tarefa.fromMap(Map<String, dynamic> map) => Tarefa(
        id: map['id'],
        titulo: map['titulo'],
        descricao: map['descricao'] ?? '',
        fotoPath: map['fotoPath'],
        concluida: map['concluida'] ?? false,
      );
}