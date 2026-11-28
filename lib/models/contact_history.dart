class ContactHistory {
  final int? id;
  final String telefone;
  final String nome;
  final String empresa;
  final String templateNome;
  final bool favorito;
  final DateTime criadoEm;

  ContactHistory({
    this.id,
    required this.telefone,
    required this.nome,
    required this.empresa,
    required this.templateNome,
    required this.favorito,
    required this.criadoEm,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'telefone': telefone,
      'nome': nome,
      'empresa': empresa,
      'template_nome': templateNome,
      'favorito': favorito ? 1 : 0,
      'criado_em': criadoEm.toIso8601String(),
    };
  }

  factory ContactHistory.fromMap(
    Map<String, dynamic> map,
  ) {
    return ContactHistory(
      id: map['id'],
      telefone: map['telefone'],
      nome: map['nome'] ?? '',
      empresa: map['empresa'] ?? '',
      templateNome:
          map['template_nome'] ?? '',
      favorito:
          (map['favorito'] ?? 0) == 1,
      criadoEm: DateTime.parse(
        map['criado_em'],
      ),
    );
  }
}