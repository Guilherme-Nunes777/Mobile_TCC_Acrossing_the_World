import 'dart:ui_web' as ui_web;

import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

class SitePagePlataforma extends StatefulWidget {
  const SitePagePlataforma({super.key});

  @override
  State<SitePagePlataforma> createState() =>
      _SitePagePlataformaState();
}

class _SitePagePlataformaState
    extends State<SitePagePlataforma> {

  static const Color azul = Color(0xFF4263A6);

  static const String caminhoSite =
      'assets/assets/site/TurismoTcc-main/nossoSite/index.html';

  static int contador = 0;

  late final String viewType;
  late final web.HTMLIFrameElement iframe;

  @override
  void initState() {
    super.initState();

    viewType = 'site-empresa-${contador++}';

    iframe = web.HTMLIFrameElement()
      ..src = caminhoSite
      ..style.width = '100%'
      ..style.height = '100%'
      ..style.border = 'none'
      ..style.display = 'block';

    ui_web.platformViewRegistry.registerViewFactory(
      viewType,
      (int viewId) => iframe,
    );
  }

  void atualizarSite() {
    try {
      final janela = iframe.contentWindow;

      if (janela != null) {
        janela.location.reload();
      } else {
        iframe.src = caminhoSite;
      }
    } catch (_) {
      iframe.src = caminhoSite;
    }
  }

  void paginaAnterior() {
    try {
      iframe.contentWindow?.history.back();
    } catch (_) {
      paginaInicial();
    }
  }

  void paginaInicial() {
    iframe.src = caminhoSite;
  }

  @override
  Widget build(BuildContext context) {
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
            onPressed: paginaAnterior,
          ),
          IconButton(
            tooltip: 'Atualizar',
            icon: const Icon(Icons.refresh),
            onPressed: atualizarSite,
          ),
          IconButton(
            tooltip: 'Página inicial',
            icon: const Icon(Icons.home),
            onPressed: paginaInicial,
          ),
        ],
      ),
      body: SizedBox.expand(
        child: HtmlElementView(
          viewType: viewType,
        ),
      ),
    );
  }
}
