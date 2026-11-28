import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../models/template_message.dart';

class TemplateBackupService {

  static String exportar(
    List<TemplateMessage> templates,
  ) {
    final lista = templates
        .map(
          (t) => t.toJson(),
        )
        .toList();

    return const JsonEncoder.withIndent(
      '  ',
    ).convert(lista);
  }

  static Future<File> gerarArquivo(
    List<TemplateMessage> templates,
  ) async {

    final diretorio =
        await getApplicationDocumentsDirectory();

    final arquivo = File(
      '${diretorio.path}/templates_backup.json',
    );

    final json =
        exportar(templates);

    await arquivo.writeAsString(
      json,
    );

    return arquivo;
  }
}