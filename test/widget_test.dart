import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:toque/main.dart';

void main() {
  // Test 1 : Vérification de la page d'accueil
  testWidgets('Affichage de la page accueil TOQUE',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('TOQUÉ'), findsOneWidget);

    expect(
      find.text('Recettes populaires'),
      findsOneWidget,
    );

    expect(find.byType(TextField), findsOneWidget);
  });

  // Test 2 : Affichage des recettes
  testWidgets('Affichage des recettes disponibles',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(
      find.text('Pâtes crémeuses au poulet'),
      findsOneWidget,
    );

    expect(
      find.text('Salade méditerranéenne'),
      findsOneWidget,
    );
  });

  // Test 3 : Recherche dynamique
  testWidgets('Recherche par nom de recette',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(
      find.byType(TextField),
      'poulet',
    );

    await tester.pumpAndSettle();

    expect(
      find.text('Pâtes crémeuses au poulet'),
      findsOneWidget,
    );

    expect(
      find.text('Salade méditerranéenne'),
      findsNothing,
    );
  });

  // Test 4 : Recherche sans résultat
  testWidgets('Recherche sans resultat',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(
      find.byType(TextField),
      'pizza',
    );

    await tester.pumpAndSettle();

    expect(
      find.text('Aucune recette trouvée'),
      findsOneWidget,
    );
  });

  // Test 5 : Navigation vers les favoris
  testWidgets('Navigation vers les favoris',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Favoris'));
    await tester.pumpAndSettle();

    expect(
      find.text('Mes favoris'),
      findsOneWidget,
    );
  });

  // Test 6 : Navigation vers les recettes personnelles
  testWidgets('Navigation vers mes recettes',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Mes recettes'));
    await tester.pumpAndSettle();

    expect(
      find.text('Ajouter une recette'),
      findsOneWidget,
    );
  });

  // Test 7 : Ouverture du formulaire
  testWidgets('Ouverture du formulaire de recette',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Mes recettes'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Ajouter une recette'));
    await tester.pumpAndSettle();

    expect(find.byType(Form), findsOneWidget);

    expect(
      find.text('Créer ma recette'),
      findsOneWidget,
    );
  });
}