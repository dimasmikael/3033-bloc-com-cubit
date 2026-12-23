# 🎬 Bilheteria Panucci

[![CI](https://github.com/dimasmikael/3033-bloc-com-cubit/actions/workflows/ci.yml/badge.svg)](https://github.com/dimasmikael/3033-bloc-com-cubit/actions/workflows/ci.yml)
[![Segurança](https://github.com/dimasmikael/3033-bloc-com-cubit/actions/workflows/seguranca.yml/badge.svg)](https://github.com/dimasmikael/3033-bloc-com-cubit/actions/workflows/seguranca.yml)
![Flutter](https://img.shields.io/badge/Flutter-3.47.7-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.13-0175C2?logo=dart&logoColor=white)
![Estado](https://img.shields.io/badge/estado-BLoC%2FCubit-6f42c1)

> **Projeto de curso** (Alura, *Flutter: aplicando BLoC com Cubit*), usado aqui para praticar estado com Cubit e um pipeline de segurança. Veja os [créditos](#-créditos).

App Flutter de bilheteria de cinema: lista filmes obtidos por HTTP, mostra detalhes e sessões e monta o resumo do pedido. O foco é o **gerenciamento de estado com Cubit**, separando interface, lógica e acesso a dados.

## 📱 Telas

| Catálogo | Filtro por gênero | Detalhes e sessões | Pedido |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/home.png" width="200" alt="Grade de filmes"> | <img src="docs/screenshots/filtro.png" width="200" alt="Filmes filtrados por Terror"> | <img src="docs/screenshots/detalhes.png" width="200" alt="Detalhes do filme e horários"> | <img src="docs/screenshots/pedido.png" width="200" alt="Resumo do pedido"> |

## ✨ Funcionalidades

- Catálogo de filmes em grade, carregado de um JSON remoto
- Filtro por gênero, com aviso quando não há filmes
- Tema que muda de cor conforme o gênero escolhido ou o filme aberto
- Estados de carregamento, sucesso e erro tratados na interface
- Tela do filme com classificação indicativa, duração, sinopse e horários
- Resumo do pedido com a sessão escolhida

## 🧠 Arquitetura

```mermaid
flowchart LR
    UI["Home (BlocBuilder)"] -->|getMovies / getMoviesByGenre| C[HomeCubit]
    C -->|fetchMovies / fetchMoviesByGenre| S[HomeService]
    S -->|HTTP GET| J[(movies.json)]
    C -->|emit| E["HomeInitial · HomeLoading · HomeSuccess · HomeError"]
    E --> UI
    UI -->|changeTheme| T[ThemeCubit]
    T -->|ThemeData| A[MaterialApp]
```

A tela não faz requisições: ela chama o `HomeCubit` e se reconstrói conforme o estado emitido.

```
lib/
├── components/    # widgets reutilizáveis (cards, filtro, checkout)
├── logic/cubit/   # HomeCubit, seus estados e ThemeCubit
├── models/        # Movie
├── screens/       # Home, MovieScreen, Checkout
├── services/      # acesso HTTP
└── themes/        # tema do app
```

## 🛠️ Tecnologias

- [Flutter](https://flutter.dev) e [Dart](https://dart.dev)
- [bloc](https://pub.dev/packages/bloc) e [flutter_bloc](https://pub.dev/packages/flutter_bloc)
- [http](https://pub.dev/packages/http)
- [GitHub Actions](.github/workflows/ci.yml): análise estática e testes a cada push e pull request

## 🚀 Como rodar

Requer Flutter 3.47.7 (versão usada no CI) e um emulador ou aparelho.

```bash
git clone https://github.com/dimasmikael/3033-bloc-com-cubit.git
cd 3033-bloc-com-cubit
flutter pub get
flutter run
```

## ✅ Qualidade

```bash
flutter analyze
flutter test
```

Os testes cobrem a conversão de JSON para `Movie`, os estados do `HomeCubit` (sucesso, erro e respostas fora de ordem) e a troca de cor do `ThemeCubit`.

## 🔒 Pipeline de segurança

Roda a cada push, pull request e uma vez por semana ([workflow](.github/workflows/seguranca.yml)).

| Checagem | O que procura | Ferramenta |
|---|---|---|
| Segredos | Senha ou chave no código e no histórico | gitleaks |
| Dependências (SCA) | Biblioteca com falha conhecida | OSV-Scanner |
| Inventário (SBOM) | Lista de componentes do app | CycloneDX |
| Workflows (SAST) | Padrões inseguros no próprio pipeline | CodeQL |

As actions são fixadas por hash, cada job pede só a permissão de que precisa, o lockfile é congelado no CI e o Dependabot acompanha pacotes e actions.

## 🗺️ Próximos passos

- [ ] Implementar a ação do botão "Pedir" e calcular o total (hoje é fixo)
- [ ] Atualizar as dependências para as versões principais mais recentes

## 🎓 Créditos

Projeto desenvolvido a partir do curso **Flutter: aplicando BLoC com Cubit**, da [Alura](https://www.alura.com.br). Repositório original: [alura-cursos/3033-bloc-com-cubit](https://github.com/alura-cursos/3033-bloc-com-cubit). Os pôsteres pertencem aos respectivos detentores e aparecem apenas para fins educacionais.
