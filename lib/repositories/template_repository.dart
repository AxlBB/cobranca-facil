import '../database/database_helper.dart';
import '../models/template_message.dart';

class TemplateRepository {

  Future<List<TemplateMessage>> listar() async {

    final db =
        await DatabaseHelper.instance.database;

    final result = await db.query(
      'templates',
      orderBy: 'nome ASC',
    );

    return result
        .map(
          (e) => TemplateMessage.fromMap(e),
        )
        .toList();
  }

  Future<List<TemplateMessage>>
      listarTodos() async {

    final db =
        await DatabaseHelper.instance.database;

    final result = await db.query(
      'templates',
    );

    return result
        .map(
          (e) => TemplateMessage.fromMap(e),
        )
        .toList();
  }

  Future<int> inserir(
    TemplateMessage template,
  ) async {

    final db =
        await DatabaseHelper.instance.database;

    return await db.insert(
      'templates',
      template.toMap(),
    );
  }

  Future<int> atualizar(
    TemplateMessage template,
  ) async {

    final db =
        await DatabaseHelper.instance.database;

    return await db.update(
      'templates',
      template.toMap(),
      where: 'id = ?',
      whereArgs: [template.id],
    );
  }

  Future<int> excluir(
    int id,
  ) async {

    final db =
        await DatabaseHelper.instance.database;

    return await db.delete(
      'templates',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
  Future<void> importar(
    List<TemplateMessage> templates,
  ) async {

    final db =
        await DatabaseHelper.instance.database;

    for (final template in templates) {

      final existente =
          await db.query(
        'templates',
        where: 'nome = ?',
        whereArgs: [template.nome],
        limit: 1,
      );

      if (existente.isNotEmpty) {
        continue;
      }

      await db.insert(
        'templates',
        template.toMap(),
      );
    }
  }
}