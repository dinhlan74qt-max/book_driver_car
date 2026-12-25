import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:book_drive_car/core/helper/vehicle_image_cropper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<Uint8List> _samplePng() async {
  final recorder = ui.PictureRecorder();
  Canvas(recorder).drawColor(Colors.blue, BlendMode.src);
  final picture = recorder.endRecording();
  final image = await picture.toImage(800, 500);
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  picture.dispose();
  return data!.buffer.asUint8List();
}

// The engine decodes and encodes images outside the test's fake clock.
Future<void> _waitFor(WidgetTester tester, bool Function() ready) async {
  for (var i = 0; i < 100 && !ready(); i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await tester.pump(const Duration(milliseconds: 16));
  }
  expect(ready(), isTrue);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Uint8List png;
  setUpAll(() async {
    png = await _samplePng();
  });

  late Completer<Uint8List?> result;

  Future<void> openSheet(WidgetTester tester, {bool invalid = false}) async {
    result = Completer<Uint8List?>();
    await tester.binding.setSurfaceSize(const Size(430, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        initialRoute: '/picker',
        routes: {
          '/': (_) => const Scaffold(body: Text('Home')),
          '/picker': (context) => Scaffold(
            body: TextButton(
              onPressed: () => showVehicleLandscapeCropper(
                context,
                bytes: invalid ? Uint8List.fromList([1, 2, 3]) : png,
                title: 'Crop',
              ).then(result.complete),
              child: const Text('Picker'),
            ),
          ),
        },
      ),
    );
    await tester.tap(find.text('Picker'));
    await tester.pump();
    if (!invalid) {
      await _waitFor(
        tester,
        () => find.byType(InteractiveViewer).evaluate().isNotEmpty,
      );
      await tester.pumpAndSettle();
    }
  }

  Future<void> checkDismissal(WidgetTester tester) async {
    await _waitFor(tester, () => result.isCompleted);
    await tester.pumpAndSettle();
    expect(find.text('Crop'), findsNothing);
    expect(find.text('Picker'), findsOneWidget);
    expect(tester.takeException(), isNull);
  }

  testWidgets('Invalid image closes only the cropper and returns null', (
    tester,
  ) async {
    await openSheet(tester, invalid: true);
    await checkDismissal(tester);
    expect(await result.future, isNull);
  });

  testWidgets('Export failure returns null without popping the picker', (
    tester,
  ) async {
    await openSheet(tester);
    final viewer = tester.widget<InteractiveViewer>(
      find.byType(InteractiveViewer),
    );
    // Simulate a non-invertible viewport when mapping the crop to image pixels.
    viewer.transformationController!.value.setEntry(2, 2, 0);
    await tester.tap(find.text('Dùng ảnh này'));
    await checkDismissal(tester);
    expect(await result.future, isNull);
  });

  testWidgets('Cancel discards the image and keeps the picker', (tester) async {
    await openSheet(tester);
    await tester.tap(find.byIcon(Icons.close_rounded));
    await checkDismissal(tester);
    expect(await result.future, isNull);
  });

  testWidgets('Confirm returns a 1000 x 625 PNG at the default ratio', (
    tester,
  ) async {
    await openSheet(tester);
    await tester.tap(find.text('Dùng ảnh này'));
    await checkDismissal(tester);
    final bytes = (await result.future)!;
    expect(bytes.take(8), [137, 80, 78, 71, 13, 10, 26, 10]);
    final header = ByteData.sublistView(bytes);
    expect(header.getUint32(16), 1000);
    expect(header.getUint32(20), 625);
  });

  testWidgets('Back during export cannot dismiss a second route', (
    tester,
  ) async {
    await openSheet(tester);
    await tester.tap(find.text('Dùng ảnh này'));
    await tester.pump();
    expect(find.text('Đang lưu...'), findsOneWidget);
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await _waitFor(tester, () => find.text('Đang lưu...').evaluate().isEmpty);
    await checkDismissal(tester);
    expect(await result.future, isNull);
  });
}
