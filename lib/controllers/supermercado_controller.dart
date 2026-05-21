import '../models/supermercado.dart';
import '../repositories/supermercado_repository.dart';

class SupermercadoController {

  final repository = SupermercadoRepository();

  Future<void> salvar(
    String nome,
    String endereco,
  ) async {

    final supermercado = Supermercado(
      nome: nome,
      endereco: endereco,
    );

    await repository.inserir(supermercado);
  }

  Future<List<Supermercado>> listar() async {

    return await repository.buscarTodos();
  }
}