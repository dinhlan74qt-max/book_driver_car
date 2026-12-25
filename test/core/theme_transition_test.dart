import 'package:book_drive_car/core/theme/theme_controller.dart';
import 'package:book_drive_car/core/theme/theme_transition_wrapper.dart';
import 'package:flutter/material.dart';
// CarNow's test suite lives under lib/test.
// ignore: depend_on_referenced_packages
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final reveal = find.descendant(
    of: find.byType(ThemeTransitionWrapper),
    matching: find.byWidgetPredicate(
      (widget) => widget is CustomPaint && widget.painter != null,
    ),
  );

  setUp(() async {
    SharedPreferences.setMockInitialValues({'app_theme_mode': 'light'});
    await themeController.init();
  });

  testWidgets('reveals both themes and removes the old frame', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(375, 667);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const _ThemeHarness());
    expect(find.text('light'), findsOneWidget);

    await themeController.setThemeMode(
      ThemeMode.dark,
      origin: const Offset(20, 500),
    );
    await tester.pump();
    expect(find.text('dark'), findsOneWidget);
    expect(reveal, findsOneWidget);

    await tester.pump(const Duration(milliseconds: 100));
    expect(reveal, findsOneWidget);
    await tester.pumpAndSettle();
    expect(reveal, findsNothing);

    tester.view.physicalSize = const Size(667, 375);
    await tester.pump();
    await themeController.setThemeMode(ThemeMode.light);
    await tester.pump();
    expect(find.text('light'), findsOneWidget);
    expect(reveal, findsOneWidget);
    await tester.pumpAndSettle();
    expect(reveal, findsNothing);
  });

  testWidgets('switches instantly when animations are disabled', (
    tester,
  ) async {
    final dispatcher = tester.binding.platformDispatcher;
    dispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(
      disableAnimations: true,
    );
    addTearDown(dispatcher.clearAccessibilityFeaturesTestValue);
    await tester.pumpWidget(const _ThemeHarness());

    await themeController.setThemeMode(ThemeMode.dark);
    await tester.pump();
    expect(find.text('dark'), findsOneWidget);
    expect(reveal, findsNothing);
  });

  testWidgets('skips the reveal when system mode has the same brightness', (
    tester,
  ) async {
    final dispatcher = tester.binding.platformDispatcher;
    dispatcher.platformBrightnessTestValue = Brightness.light;
    addTearDown(dispatcher.clearPlatformBrightnessTestValue);
    await tester.pumpWidget(const _ThemeHarness());

    await themeController.setThemeMode(ThemeMode.system);
    await tester.pump();
    expect(themeController.themeMode, ThemeMode.system);
    expect(find.text('light'), findsOneWidget);
    expect(reveal, findsNothing);
  });
}

class _ThemeHarness extends StatelessWidget {
  const _ThemeHarness();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeController,
      builder: (context, _) => MaterialApp(
        theme: ThemeData.light(),
        darkTheme: ThemeData.dark(),
        themeMode: themeController.themeMode,
        themeAnimationDuration: Duration.zero,
        builder: (context, child) => ThemeTransitionWrapper(child: child!),
        home: Builder(
          builder: (context) =>
              Center(child: Text(Theme.of(context).brightness.name)),
        ),
      ),
    );
  }
}
