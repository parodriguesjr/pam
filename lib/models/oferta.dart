class Oferta {
  int? id;
  String titulo;
  String descricao;
  double preco;
  int supermercadoId;

  Oferta({
    this.id,
    required this.titulo,
    required this.descricao,
    required this.preco,
    required this.supermercadoId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titulo': titulo,
      'descricao': descricao,
      'preco': preco,
      'supermercado_id': supermercadoId,
    };
  }

  factory Oferta.fromMap(Map<String, dynamic> map) {
    return Oferta(
      id: map['id'],
      titulo: map['titulo'],
      descricao: map['descricao'],
      preco: map['preco'],
      supermercadoId: map['supermercado_id'],
    );
  }
}