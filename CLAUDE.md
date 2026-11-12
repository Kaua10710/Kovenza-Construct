# Kovenza Construction

App Flutter (Android, iOS e Web). Pacote Dart: `kovenza_construction`. Org: `com.kovenza`.

## Comandos

- `flutter pub get`: instalar dependências
- `flutter run`: rodar o app (escolha o dispositivo ou use `-d chrome`)
- `flutter analyze`: checar lint; deve terminar sem avisos
- `flutter test`: rodar os testes
- `dart format .`: formatar o código

Antes de considerar uma tarefa pronta, rode `flutter analyze` e `flutter test`.

## Estrutura de `lib/`

```
lib/
  main.dart              ponto de entrada; só chama runApp
  app.dart               MaterialApp, temas e tela inicial
  core/                  código compartilhado por todo o app
    constants/           textos e valores fixos (app_strings.dart)
    theme/               cores da marca e ThemeData (Material 3)
  features/              uma pasta por funcionalidade
    <feature>/
      data/              acesso a API/banco, modelos e repositórios
      domain/            regras de negócio e entidades (quando fizer sentido)
      presentation/      telas (pages) e widgets da funcionalidade
  shared/widgets/        widgets reutilizados por mais de uma feature (criar quando precisar)
```

## Convenções

- Organização por funcionalidade: código novo vai em `lib/features/<nome>/`.
- Nomes de arquivo em `snake_case`; páginas terminam em `_page.dart`.
- Cores só em `core/theme/app_colors.dart`; nas telas use `Theme.of(context).colorScheme`.
- Textos fixos em `core/constants/app_strings.dart`.
- Interface e textos do app em português do Brasil.
- Testes em `test/`, espelhando a estrutura de `lib/`.

## Decisões ainda em aberto

- Gerenciamento de estado (ex.: Riverpod, Bloc, Provider)
- Navegação (ex.: go_router)
- Backend (ex.: Supabase, Firebase, API própria)
- Cores e identidade visual definitivas (hoje a cor base é provisória)
