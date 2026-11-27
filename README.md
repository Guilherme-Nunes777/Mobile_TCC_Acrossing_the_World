# Acrossing the World — Mobile

Aplicativo complementar do **Acrossing the World**, um jogo educativo de exploração cultural desenvolvido como Trabalho de Conclusão de Curso em **Programação de Jogos Digitais** na **ETEC Professor Basilides de Godoy**.

O app reúne os quatro destinos do jogo, informações sobre os personagens, a apresentação da equipe e a documentação acadêmica. A **Friends Dev** é a desenvolvedora fictícia do projeto. A **Horizon Travel** é a agência de viagens fictícia que orienta a aventura no jogo em Unity.

[Wiki do aplicativo](https://github.com/Guilherme-Nunes777/Mobile_TCC_Acrossing_the_World/wiki) · [Documentação final do TCC em PDF](assets/documentation/Acrossing_the_World_Documentacao.pdf) · [Repositório do jogo em Unity](https://github.com/GustavoTM2/TCC_Acrossing_the_World)

## O que você encontra no app

| Tela | Conteúdo |
|---|---|
| **Home** | Galeria com imagens das quatro fases e acesso às demais telas. |
| **Empresa** | História, missão, visão e valores da Friends Dev. O botão **Acessar nosso site** abre o site institucional dentro do app. |
| **Jogo** | Fichas dos destinos com cenário, personagem, objeto cultural e etapas da aventura em Unity. |
| **Equipe** | Cartões com os quatro integrantes e suas áreas de atuação. |
| **Créditos** | Professores, agradecimentos, referências e o PDF final. A versão nativa abre o PDF no app, e a versão Web oferece o download. |

## Destinos

| Fase | Personagem | Recompensa no jogo Unity |
|---|---|---|
| Egito | Amira | Velho Escaravelho |
| Brasil | Lucas | Berimbau antigo |
| Itália | Sofia | Miniatura da Ferrari F40 |
| Japão | Kenji | Katana Cerimonial Okoizume |

| Egito | Brasil |
|---|---|
| ![Cenário do Egito na galeria do aplicativo](assets/images/fase_egito.png) | ![Cenário do Brasil na galeria do aplicativo](assets/images/fase_brasil.png) |
| **Itália** | **Japão** |
| ![Cenário da Itália na galeria do aplicativo](assets/images/fase_italia.png) | ![Cenário do Japão na galeria do aplicativo](assets/images/fase_japao.png) |

## Como executar

O [arquivo de dependências resolvidas](pubspec.lock) registra **Flutter 3.44.0 ou superior** e **Dart 3.12.0 até antes de 4.0.0**. Use um SDK Flutter compatível e confira a configuração com `flutter doctor`.

```sh
git clone https://github.com/Guilherme-Nunes777/Mobile_TCC_Acrossing_the_World.git
cd Mobile_TCC_Acrossing_the_World
flutter pub get
flutter devices
```

- **Web.** Com o Chrome instalado, execute `flutter run -d chrome`.
- **Android.** Abra um emulador ou conecte um aparelho e execute `flutter run -d ID_DO_DISPOSITIVO`. Substitua o identificador pelo que aparece em `flutter devices`.
- **iOS.** No macOS, use o Xcode para iniciar um simulador ou configurar o aparelho e selecione o dispositivo com `flutter run -d ID_DO_DISPOSITIVO`.

O site da Friends Dev é carregado dos arquivos incluídos no aplicativo. Em Android e iOS, ele abre em uma WebView. Na versão Web, é exibido em um iframe. Consulte a [integração do site](https://github.com/Guilherme-Nunes777/Mobile_TCC_Acrossing_the_World/wiki/Site-da-empresa).

## Estrutura do projeto

| Caminho | Responsabilidade |
|---|---|
| [`lib/main.dart`](lib/main.dart) | Inicialização do Flutter e abertura da Home. |
| [`lib/pages/`](lib/pages/) | Telas, visualizador de PDF e integração do site. |
| [`lib/models/`](lib/models/) e [`lib/services/`](lib/services/) | Modelos Dart, leitura dos dados e download do PDF na Web. |
| [`lib/widgets/`](lib/widgets/) e [`lib/theme/`](lib/theme/) | Componentes reutilizáveis e cores do aplicativo. |
| [`assets/data/conteudo.json`](assets/data/conteudo.json) | Textos, galeria, destinos, equipe, referências e caminhos dos arquivos. |
| [`assets/images/`](assets/images/), [`assets/site/`](assets/site/) e [`assets/documentation/`](assets/documentation/) | Imagens, arquivos do site e PDF do TCC. |
| [`test/`](test/) | Testes da Home e do carrossel. |

As dependências estão no [`pubspec.yaml`](pubspec.yaml). O app usa `pdfrx` para visualizar o PDF, `url_launcher` para referências externas, `webview_flutter` para o site nas plataformas móveis e `web` para integrá-lo ao navegador.

## Testes

```sh
flutter analyze
flutter test
```

O repositório inclui testes da tela inicial, da leitura e decodificação das quatro imagens da galeria e da navegação do carrossel. O [roteiro de demonstração](https://github.com/Guilherme-Nunes777/Mobile_TCC_Acrossing_the_World/wiki/Executar-e-testar) lista o que conferir em cada tela, incluindo o site e o PDF.

## Equipe

| Integrante | Área de atuação registrada no Mobile |
|---|---|
| Davi Carvalho da Silva Clemente | Level design |
| Filipe Ichiro Rabelo Okuizumi | Modelagem 3D |
| Guilherme Nunes dos Santos | Programação full stack |
| Gustavo Teixeira Marques | Programação e design de som |

## Licença

O repositório inclui a [licença MIT](LICENSE). As referências culturais e os agradecimentos estão na seção **Créditos** do aplicativo.
