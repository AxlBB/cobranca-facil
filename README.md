# Conversa Fácil

Aplicativo Flutter para geração de mensagens de cobrança via WhatsApp utilizando templates personalizáveis.

## Funcionalidades

- Cadastro de templates
- Edição de templates
- Exclusão de templates
- Variáveis dinâmicas:
  - {ANALISTA}
  - {NOME}
  - {EMPRESA}
- Geração automática de mensagens
- Cópia da mensagem para a área de transferência
- Abertura direta do WhatsApp
- Histórico de contatos
- Favoritos
- Busca no histórico
- Exportação de templates
- Importação de templates
- Backup em JSON

## Tecnologias

- Flutter
- Dart
- SQLite (sqflite)

## Estrutura do Projeto

```text
lib/
├── database/
├── models/
├── repositories/
├── screens/
│   ├── about/
│   ├── history/
│   ├── home/
│   ├── settings/
│   └── templates/
├── services/
└── main.dart
```

## Instalação

```bash
git clone <repositorio>
cd cobranca_facil
flutter pub get
flutter run
```

## Backup

O aplicativo permite:

- Exportar templates para JSON
- Compartilhar arquivo de backup
- Importar templates
- Ignorar templates duplicados

## Autor

AxlBB

## Licença

Projeto para uso pessoal e estudos.
