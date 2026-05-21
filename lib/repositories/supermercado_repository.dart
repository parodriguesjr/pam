import '../core/database/database_helper.dart';
import '../models/supermercado.dart';

class SupermercadoRepository {

  Future<int> inserir(Supermercado supermercado) async {

    final db = await DatabaseHelper.instance.database;

    return await db.insert(
      'supermercados',
      supermercado.toMap(),
    );
  }

  Future<List<Supermercado>> buscarTodos() async {

    final db = await DatabaseHelper.instance.database;

    final result = await db.query('supermercados');

    return result
        .map((map) => Supermercado.fromMap(map))
        .toList();
  }
}