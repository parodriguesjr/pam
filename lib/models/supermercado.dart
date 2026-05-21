class Supermercado {
  int? id;
  String nome;
  String endereco;

  Supermercado({
    this.id,
    required this.nome,
    required this.endereco,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'endereco': endereco,
    };
  }

  factory Supermercado.fromMap(Map<String, dynamic> map) {
    return Supermercado(
      id: map['id'],
      nome: map['nome'],
      endereco: map['endereco'],
    );
  }
}