import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:madridista/models/jugador_model.dart';
import 'package:madridista/models/partido_model.dart';
import 'package:madridista/routes/app_routes.dart';
import 'package:madridista/screens/detalles_screen.dart';
import 'package:madridista/screens/home_screen.dart';
import 'package:madridista/themes/app_theme.dart';

void main() {
  test('Partido.fromJson parses score and fallback values', () {
    final conMarcador = Partido.fromJson({
      'idEvent': '123',
      'strHomeTeam': 'Real Madrid',
      'strAwayTeam': 'Barcelona',
      'intHomeScore': '3',
      'intAwayScore': '1',
      'dateEvent': '2026-10-26',
      'strDescriptionEN': '',
    });

    expect(conMarcador.id, '123');
    expect(conMarcador.titulo, 'Real Madrid vs Barcelona');
    expect(conMarcador.resultado, '3 - 1');
    expect(conMarcador.fecha, '2026-10-26');
    expect(conMarcador.descripcion, 'Partido oficial del Real Madrid.');

    final porJugar = Partido.fromJson({
      'idEvent': 456,
      'strHomeTeam': 'Real Madrid',
      'strAwayTeam': 'Sevilla',
    });

    expect(porJugar.id, '456');
    expect(porJugar.resultado, 'Por jugar');
  });

  test('Jugador.fromJson parses fields and fallbacks', () {
    final jugador = Jugador.fromJson({
      'idPlayer': '7',
      'strPlayer': 'Vinicius Junior',
      'strPosition': 'Forward',
      'strNationality': 'Brazil',
    });

    expect(jugador.id, '7');
    expect(jugador.nombre, 'Vinicius Junior');
    expect(jugador.posicion, 'Forward');
    expect(jugador.nacionalidad, 'Brazil');
    expect(jugador.descripcion, 'Jugador de la plantilla del Real Madrid.');
  });

  testWidgets('DetallesScreen displays Partido arguments', (tester) async {
    final partido = Partido(
      id: '99',
      titulo: 'Real Madrid vs Milan',
      fecha: '2026-11-05',
      resultado: '2 - 0',
      descripcion: 'Victoria en casa.',
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.temaMadridista,
        home: Builder(
          builder: (context) => ElevatedButton(
            onPressed: () => Navigator.pushNamed(
              context,
              AppRoutes.detalles,
              arguments: partido,
            ),
            child: const Text('Abrir'),
          ),
        ),
        routes: {
          AppRoutes.detalles: (context) => const DetallesScreen(),
        },
      ),
    );

    await tester.tap(find.text('Abrir'));
    await tester.pumpAndSettle();

    expect(find.text('Real Madrid vs Milan'), findsWidgets);
    expect(find.text('Fecha: 2026-11-05 | Resultado: 2 - 0'), findsOneWidget);
    expect(find.text('ID Partido: 99'), findsOneWidget);
    expect(find.text('Victoria en casa.'), findsOneWidget);
  });

  testWidgets('HomeScreen renders MADRIDISTA header and action icons',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.temaMadridista,
        home: const HomeScreen(),
      ),
    );

    expect(find.text('MADRIDISTA'), findsOneWidget);
    expect(find.byIcon(Icons.groups), findsOneWidget);
    expect(find.byIcon(Icons.info_outline), findsOneWidget);

    await tester.pumpAndSettle();
  });
}
