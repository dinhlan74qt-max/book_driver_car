import 'package:book_drive_car/core/theme/app_colors.dart';
import 'package:book_drive_car/features/profile/presentation/widget/vehicle_registration_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Registration title retains original border and shadow alpha', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: VehicleRegistrationSectionTitle(
            title: 'Xe',
            subtitle: 'Thông tin',
          ),
        ),
      ),
    );
    final container = tester
        .widgetList<Container>(
          find.descendant(
            of: find.byType(VehicleRegistrationSectionTitle),
            matching: find.byType(Container),
          ),
        )
        .first;
    final decoration = container.decoration! as BoxDecoration;
    expect(
      (decoration.border! as Border).top.color,
      AppColors.border.withAlpha(166),
    );
    expect(decoration.boxShadow!.single.color, const Color(0x08000000));
  });

  for (final flip in [false, true]) {
    testWidgets(
      'Vehicle illustration mirrors only the horizontal axis (flip: $flip)',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: SizedBox(
                width: 340,
                child: VehicleRegistrationPhotoTile(
                  title: 'Xe',
                  subtitle: 'Ảnh xe',
                  illustrationAsset: 'assets/icons/car_left.svg',
                  flipIllustrationHorizontally: flip,
                  previewBytes: null,
                  onTap: () {},
                ),
              ),
            ),
          ),
        );
        final transform = tester.widget<Transform>(
          find.byWidgetPredicate(
            (widget) => widget is Transform && widget.child is SvgPicture,
          ),
        );
        final expected = Matrix4.identity();
        if (flip) expected.setEntry(0, 0, -1);
        expect(transform.transform.storage, orderedEquals(expected.storage));
        expect(transform.alignment, Alignment.center);
      },
    );
  }
}
