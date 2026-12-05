# Conversa Fácil

Aplicativo para criação e envio de mensagens personalizadas pelo WhatsApp, utilizando templates, mensagem livre, histórico de contatos e recursos de produtividade.

## Funcionalidades

- Cadastro de templates
- Edição de templates
- Exclusão de templates
- Variáveis dinâmicas:
  - {USUARIO}
  - {NOME}
  - {EMPRESA}
- Compatibilidade com {ANALISTA}
- Geração automática de mensagens
- Mensagem Livre
- Edição da mensagem antes do envio
- Cópia da mensagem para a área de transferência
- Abertura direta do WhatsApp
- Histórico de contatos
- Favoritos
- Busca no histórico
- Exportação de templates
- Importação de templates
- Backup em JSON
- Tela de Ajuda integrada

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
cd conversa_facil
flutter pub get
flutter run
```

## Backup

O aplicativo permite:

- Exportar templates para JSON
- Compartilhar arquivo de backup
- Importar templates
- Ignorar templates duplicados

## Versões

### 1.1.0

- Conversa Fácil (novo nome)
- Mensagem Livre
- Tela de Ajuda
- Variável {USUARIO}
- Compatibilidade com {ANALISTA}
- Melhorias visuais

### 1.0.0

- Primeira versão estável
- Templates
- Histórico
- Favoritos
- Backup


## Autor

AxlBB

## Licença

Projeto para uso pessoal e estudos.
