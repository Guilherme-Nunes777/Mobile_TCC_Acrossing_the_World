import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:webview_flutter/webview_flutter.dart';

class SitePagePlataforma extends StatefulWidget {
  const SitePagePlataforma({super.key});

  @override
  State<SitePagePlataforma> createState() =>
      _SitePagePlataformaState();
}

class _SitePagePlataformaState
    extends State<SitePagePlataforma> {

  static const String caminhoSite =
      'assets/site/TurismoTcc-main/nossoSite/index.html';

  static const Color azul = Color(0xFF4263A6);

  WebViewController? controller;

  int progresso = 0;
  String? mensagemErro;

  @override
  void initState() {
    super.initState();

    if (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS) {

      controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setBackgroundColor(Colors.white)
        ..setNavigationDelegate(
          NavigationDelegate(
            onPageStarted: (String url) {
              if (mounted) {
                setState(() {
                  progresso = 0;
                  mensagemErro = null;
                });
              }
            },
            onProgress: (int valor) {
              if (mounted) {
                setState(() {
                  progresso = valor;
                });
              }
            },
            onPageFinished: (String url) {
              if (mounted) {
                setState(() {
                  progresso = 100;
                });
              }
            },
            onWebResourceError: (WebResourceError erro) {
              if (mounted && erro.isForMainFrame == true) {
                setState(() {
                  mensagemErro = erro.description;
                  progresso = 100;
                });
              }
            },
          ),
        )
        ..loadFlutterAsset(caminhoSite);
    }
  }

  @override
  Widget build(BuildContext context) {
    final webController = controller;

    if (webController == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Site da Empresa'),
          backgroundColor: azul,
          foregroundColor: Colors.white,
        ),
        body: const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Utilize o Chrome, Android ou iOS '
              'para acessar o site.',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Site da Empresa',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: azul,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: 'Página anterior',
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () async {
              if (await webController.canGoBack()) {
                await webController.goBack();
              }
            },
          ),
          IconButton(
            tooltip: 'Atualizar',
            icon: const Icon(Icons.refresh),
            onPressed: () {
              webController.reload();
            },
          ),
          IconButton(
            tooltip: 'Página inicial',
            icon: const Icon(Icons.home),
            onPressed: () {
              webController.loadFlutterAsset(caminhoSite);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          if (progresso < 100)
            LinearProgressIndicator(
              value: progresso / 100,
              color: azul,
            ),

          if (mensagemErro != null)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Erro ao carregar o site: $mensagemErro',
                style: const TextStyle(
                  color: Colors.red,
                ),
              ),
            ),

          Expanded(
            child: WebViewWidget(
              controller: webController,
            ),
          ),
        ],
      ),
    );
  }
}
