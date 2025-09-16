import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:mundolibro/main.dart';
import 'package:mundolibro/providers/app_provider.dart';

void main() {
  group('MundoLibro App Tests', () {
    testWidgets('App should start with splash screen', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const MundoLibroApp());

      // Verify that the splash screen is displayed
      expect(find.text('MundoLibro'), findsOneWidget);
      expect(find.text('Votre librairie en ligne'), findsOneWidget);
    });

    testWidgets('App should have provider setup', (WidgetTester tester) async {
      await tester.pumpWidget(const MundoLibroApp());

      // Verify that the AppProvider is available
      expect(find.byType(ChangeNotifierProvider<AppProvider>), findsOneWidget);
    });

    testWidgets('App should use correct theme', (WidgetTester tester) async {
      await tester.pumpWidget(const MundoLibroApp());

      // Verify that the app uses MaterialApp
      expect(find.byType(MaterialApp), findsOneWidget);
    });
  });

  group('AppProvider Tests', () {
    test('AppProvider should initialize correctly', () {
      final provider = AppProvider();
      expect(provider.isLoading, false);
      expect(provider.error, '');
      expect(provider.isDarkMode, false);
    });

    test('AppProvider should toggle theme', () {
      final provider = AppProvider();
      expect(provider.isDarkMode, false);
      
      provider.toggleTheme();
      expect(provider.isDarkMode, true);
      
      provider.toggleTheme();
      expect(provider.isDarkMode, false);
    });
  });
}
