import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_tcc/main.dart';
import 'package:mobile_tcc/models/conteudo.dart';
import 'package:mobile_tcc/pages/empresa_page.dart';

void main() {
  testWidgets(
      'Empresa abre a aba e somente o botao interno abre o site externo',
      (tester) async {
    const url = 'https://friendsdev-tcc.vercel.app/';
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    final calls = <MethodCall>[];
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return true;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    const conteudo = Conteudo(
      app: {'titulo': 'Mobile TCC'},
      home: HomeDados(
        titulo: 'HOME',
        tituloDescubra: 'DESCUBRA MAIS:',
        botoes: [
          BotaoHome(titulo: 'EMPRESA', destino: 'empresa', icone: 'empresa'),
        ],
      ),
      empresa: PaginaSimples(
        titulo: 'EMPRESA',
        imagemHeader: '',
        linkOficialUrl: url,
        linkOficialTitulo: 'Acessar nosso site',
        secoes: [
          Secao(titulo: 'QUEM SOMOS', texto: 'Friends Dev'),
          Secao(titulo: 'NOSSA HISTÓRIA')
        ],
      ),
      jogo: PaginaSimples(titulo: 'JOGO', imagemHeader: ''),
      equipe: EquipeDados(titulo: 'EQUIPE', imagemHeader: ''),
      creditos: PaginaSimples(titulo: 'CRÉDITOS', imagemHeader: ''),
    );
    await tester.pumpWidget(const MeuApp(conteudo: conteudo));
    await tester.ensureVisible(find.text('EMPRESA'));
    await tester.tap(find.text('EMPRESA'));
    await tester.pumpAndSettle();

    expect(calls, isEmpty);
    expect(find.byType(EmpresaPage), findsOneWidget);
    expect(find.text('QUEM SOMOS'), findsOneWidget);
    final botao = find.text('Acessar nosso site');
    await tester.ensureVisible(botao);
    await tester.tap(botao);
    await tester.pumpAndSettle();
    expect(calls, hasLength(1));
    expect(calls.single.method, 'launch');
    expect(calls.single.arguments['url'], url);
    expect(calls.single.arguments['useWebView'], false);
    expect(calls.single.arguments['useSafariVC'], false);
    expect(find.byType(EmpresaPage), findsOneWidget);
    expect(
        Navigator.of(tester.element(find.byType(EmpresaPage))).canPop(), true);
  });
}
