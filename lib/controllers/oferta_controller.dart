import '../models/oferta.dart';
import '../repositories/oferta_repository.dart';

class OfertaController {
  final repository = OfertaRepository();

  Future<void> salvar({
    required String titulo,
    required String descricao,
    required double preco,
    required int supermercadoId,
  }) async {
    final oferta = Oferta(
      titulo: titulo,
      descricao: descricao,
      preco: preco,
      supermercadoId: supermercadoId,
    );

    await repository.inserir(oferta);
  }

  Future<List<Oferta>> listar(int supermercadoId) async {
    return await repository.buscarPorSupermercado(supermercadoId);
  }

  Future<void> atualizar({
    required int id,
    required String titulo,
    required String descricao,
    required double preco,
    required int supermercadoId,
  }) async {
    final oferta = Oferta(
      id: id,
      titulo: titulo,
      descricao: descricao,
      preco: preco,
      supermercadoId: supermercadoId,
    );

    await repository.atualizar(oferta);
  }
}