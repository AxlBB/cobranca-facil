import '../database/database_helper.dart';
import '../models/contact_history.dart';

class HistoryRepository {

  Future<int> inserir(
    ContactHistory history,
  ) async {

    final db =
        await DatabaseHelper.instance.database;

    return await db.insert(
      'historico',
      history.toMap(),
    );
  }

  Future<List<ContactHistory>> listar() async {

    final db =
        await DatabaseHelper.instance.database;

    final result = await db.query(
      'historico',
      orderBy: 'favorito DESC, criado_em DESC',
    );

    return result
        .map(
          (e) => ContactHistory.fromMap(e),
        )
        .toList();
  }

  Future<void> limpar() async {

    final db =
        await DatabaseHelper.instance.database;

    await db.delete(
      'historico',
    );
  }

  Future<void> excluir(
    int id,
  ) async {

    final db =
        await DatabaseHelper.instance.database;

    await db.delete(
      'historico',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> favoritar(
    int id,
  ) async {

    final db =
        await DatabaseHelper.instance.database;

    await db.update(
      'historico',
      {
        'favorito': 1,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> desfavoritar(
    int id,
  ) async {

    final db =
        await DatabaseHelper.instance.database;

    await db.update(
      'historico',
      {
        'favorito': 0,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

}