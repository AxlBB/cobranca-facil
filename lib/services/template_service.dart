class TemplateService {
  static String processar({
    required String template,
    String? analista,
    String? nome,
    String? empresa,
  }) {
    String resultado = template;

    resultado = resultado.replaceAll(
      '{ANALISTA}',
      analista?.trim() ?? '',
    );

    resultado = resultado.replaceAll(
      '{USUARIO}',
      analista?.trim() ?? '',
    );

    resultado = resultado.replaceAll(
      '{NOME}',
      nome?.trim() ?? '',
    );

    resultado = resultado.replaceAll(
      '{EMPRESA}',
      empresa?.trim() ?? '',
    );

    resultado = resultado.replaceAll(
      RegExp(r' +'),
      ' ',
    );

    resultado = resultado.replaceAll(
      RegExp(r'\n{3,}'),
      '\n\n',
    );

    resultado = resultado.replaceAll(
      'Olá .',
      'Olá.',
    );

    resultado = resultado.replaceAll(
      'empresa .',
      'empresa.',
    );

    return resultado.trim();
  }
}