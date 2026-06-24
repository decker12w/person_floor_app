import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:person_floor_app/data/app_database.dart';
import 'package:person_floor_app/ui/person_screen.dart';
import 'package:person_floor_app/viewmodel/person_view_model.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  testWidgets('adiciona uma pessoa e ela aparece na lista', (
    WidgetTester tester,
  ) async {
    final database = await $FloorAppDatabase.inMemoryDatabaseBuilder().build();

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => PersonViewModel(database.personDao),
        child: const MaterialApp(home: PersonScreen()),
      ),
    );

    expect(find.text('Nenhuma pessoa cadastrada.'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'Maria');
    await tester.enterText(find.byType(TextField).last, '30');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Add'));
    await tester.pumpAndSettle();

    expect(find.text('Maria'), findsOneWidget);
    expect(find.text('30 anos'), findsOneWidget);
  });
}
