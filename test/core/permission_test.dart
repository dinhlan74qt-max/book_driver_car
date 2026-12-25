import 'dart:async';
import 'package:book_drive_car/core/helper/vehicle_media_permission_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Leaving screen cancels pending camera permission flow', (
    tester,
  ) async {
    const channel = MethodChannel('flutter.baseflow.com/permissions/methods');
    final pending = Completer<int>();
    final messenger = tester.binding.defaultBinaryMessenger;
    final calls = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      return pending.future;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    await tester.pumpWidget(const SizedBox(key: ValueKey('screen')));
    final context = tester.element(find.byKey(const ValueKey('screen')));
    final result = const VehicleMediaPermissionHelper().ensureCameraPermission(
      context,
    );
    await tester.pumpWidget(const SizedBox.shrink());
    pending.complete(0);
    await tester.pump();
    expect(await result, false);
    expect(calls, ['checkPermissionStatus']);
  });
}
