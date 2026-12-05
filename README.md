# MVP Associação Jardim Esperança

Aplicativo Flutter para apoiar o controle interno de uma associação comunitária.

## Funcionalidades

- Cadastro de moradores com nome, documento, telefone e endereço.
- Edição e ativação/inativação de moradores.
- Registro de entregas/benefícios por morador.
- Histórico de entregas com opção de exclusão.
- Consulta de pendências.
- Persistência local com Realm.

## Regra de pendência desta versão

Para tornar o MVP objetivo, um morador ativo é considerado pendente quando ainda não possui nenhuma entrega registrada. Essa regra pode ser alterada para considerar período, tipo de benefício, frequência ou critérios definidos pela associação.

## Requisitos

- Flutter instalado (Flutter 3.10.2 ou superior; recomenda-se uma versão estável recente).
- Android Studio ou VS Code com extensão Flutter.
- SDKs de plataforma configurados.

## Como executar

1. Extraia o projeto.
2. Abra a pasta `MVP_ASSOCIACAO_JARDIM_ESPERANCA` no VS Code.
3. No terminal, execute:

```bash
flutter pub get
dart run realm install
dart run realm generate
flutter run
```

O comando `dart run realm generate` gera os arquivos `morador.realm.dart` e `entrega.realm.dart` a partir dos modelos anotados. Esses arquivos são gerados automaticamente e não devem ser editados manualmente.

Para executar os testes:

```bash
flutter test
```

Para verificar problemas de análise:

```bash
flutter analyze
```

## Estrutura

```text
MVP_ASSOCIACAO_JARDIM_ESPERANCA/
├── lib/
│   ├── controllers/
│   │   ├── cadastro_morador_controller.dart
│   │   └── registro_entrega_controller.dart
│   ├── database/
│   │   └── realm_config.dart
│   ├── models/
│   │   ├── entrega.dart
│   │   └── morador.dart
│   ├── theme/
│   │   └── app_theme.dart
│   ├── views/
│   │   ├── cadastro_morador_view.dart
│   │   ├── consulta_pendencias_view.dart
│   │   ├── home_view.dart
│   │   └── registro_entrega_view.dart
│   └── main.dart
├── test/
│   └── registro_entrega_controller_test.dart
├── analysis_options.yaml
├── pubspec.yaml
└── README.md
```

## Observações

- Os dados ficam armazenados localmente no dispositivo em que o aplicativo é executado.
- Esta versão não possui login, sincronização em nuvem, exportação de relatórios ou cópia de segurança automática.
- O documento é armazenado como texto simples. Antes de usar em produção, defina controles de acesso, política de privacidade, backup e proteção dos dados pessoais.
- O projeto usa Realm local sem Atlas Device Sync.
