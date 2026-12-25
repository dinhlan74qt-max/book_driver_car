import 'package:book_drive_car/features/home/domain/repositories/booking_repository.dart';
import 'package:book_drive_car/features/home/presentation/view/car_detail/widgets/car_detail_date_picker_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _Bookings extends Mock implements BookingRepository {}

void main() {
  for (final brightness in Brightness.values) {
    testWidgets(
      'Date picker preserves price and selected range in $brightness',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(430, 900));
        addTearDown(() => tester.binding.setSurfaceSize(null));
        final bookings = _Bookings();
        when(() => bookings.getBookedRanges(12)).thenAnswer((_) async => []);
        final start = DateTime(2030, 1, 3);
        final end = DateTime(2030, 1, 5);
        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData(brightness: brightness),
            home: const Scaffold(),
          ),
        );
        final navigator = tester.state<NavigatorState>(find.byType(Navigator));
        final result = navigator.push<DateTimeRange>(
          MaterialPageRoute(
            builder: (_) => Scaffold(
              body: CarDetailDatePickerSheet(
                vehicleId: 12,
                bookingRepository: bookings,
                initialStart: start,
                initialEnd: end,
                hasInitialSelection: true,
                minDate: DateTime(2030),
                maxDate: DateTime(2031),
                pricePerDay: 500000,
                dateOnly: DateUtils.dateOnly,
                isSameDay: DateUtils.isSameDay,
                weekdayShortLabel: (day) => '$day',
                monthLabel: (month) => '${month.month}/${month.year}',
                daysForMonth: (month) => List.generate(
                  31,
                  (i) => DateTime(month.year, month.month, i + 1),
                ),
                formatBookingRange: (_) => '03–05/01',
                formatBookingRangeWithTime: (_) => '03–05/01',
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(
          find.text('Tổng tạm tính (2 ngày): 1.000.000 đ'),
          findsOneWidget,
        );
        final confirm = find.widgetWithText(ElevatedButton, 'Xác nhận');
        expect(confirm, findsOneWidget);
        await tester.tap(confirm);
        await tester.pumpAndSettle();
        expect(find.byType(CarDetailDatePickerSheet), findsNothing);
        expect(await result, DateTimeRange(start: start, end: end));
        verify(() => bookings.getBookedRanges(12)).called(1);
      },
    );
  }
}
