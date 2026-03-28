import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:tpc3/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Acceptance_tests', () {
    testWidgets('Reporte Instantâneo', (WidgetTester tester) async {
      // DADO QUE (Given): O cidadão abre a aplicação
      app.main();
      await tester.pumpAndSettle();

      // QUANDO (When): O cidadão tira uma fotografia
      final photoButton = find.byKey(const Key('take_photo_button'));
      await tester.tap(photoButton);
      await tester.pumpAndSettle();

      // E: A aplicação deteta as coordenadas automaticamente
      expect(find.textContaining('41.1495, -8.6083'), findsOneWidget);

      // E: O cidadão clica em submeter
      final submitButton = find.text('SUBMETER OCORRÊNCIA');
      await tester.tap(submitButton);
      await tester.pumpAndSettle();

      // ENTÃO (Then): Recebe uma confirmação imediata
      expect(find.text('Ocorrência Submetida com Sucesso!'), findsOneWidget);
    });
  });
}