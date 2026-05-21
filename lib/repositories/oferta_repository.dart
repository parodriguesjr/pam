import '../core/database/database_helper.dart';
import '../models/oferta.dart';

class OfertaRepository {

  Future<int> inserir(Oferta oferta) async {

    final db = await DatabaseHelper.instance.database;

    return await db.insert(
      'ofertas',
      oferta.toMap(),
    );
  }

  Future<List<Oferta>> buscarPorSupermercado(
    int supermercadoId,
  ) async {

    final db = await DatabaseHelper.instance.database;

    final result = await db.query(
      'ofertas',
      where: 'supermercado_id = ?',
      whereArgs: [supermercadoId],
    );

    return result
        .map((map) => Oferta.fromMap(map))
        .toList();
  }
}

Future<int> atualizar(Oferta oferta) async {

  final db = await DatabaseHelper.instance.database;

  return await db.update(

    'ofertas',

    oferta.toMap(),

    where: 'id = ?',

    whereArgs: [oferta.id],
  );
}