# Kovenza Construction

Aplicativo da Kovenza Construction, feito em Flutter para Android, iOS e Web.

## Como rodar

Pré-requisitos: [Flutter](https://docs.flutter.dev/get-started/install) (stable) e Git.

```bash
git clone https://github.com/Kaua10710/Kovenza-Construct.git KovenzaConstruction
cd KovenzaConstruction
flutter pub get
flutter run
```

Para rodar no navegador: `flutter run -d chrome`.

## Verificações

```bash
flutter analyze
flutter test
```

## Estrutura

O código fica em `lib/`, organizado por funcionalidade (`lib/features/`), com tema e
constantes compartilhados em `lib/core/`. Os detalhes estão no `CLAUDE.md`.
