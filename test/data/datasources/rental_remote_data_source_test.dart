import 'package:book_drive_car/features/rental/data/datasources/rental_remote_data_source.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import '../../helpers/test_helper.dart';

void main() {
  late Dio dio;
  late RentalRemoteDataSourceImpl source;
  setUp(() {
    dio = Dio();
    final storage = MockUserLocalStorage();
    when(storage.getAuthHeader).thenAnswer((_) async => 'Bearer test');
    source = RentalRemoteDataSourceImpl(dio, storage);
  });
  tearDown(() => dio.close());

  for (final wrapped in [true, false]) {
    test(
      'Rental history parses dates, price and vehicle (wrapped: $wrapped)',
      () async {
        final rows = [
          {
            'id': 7,
            'startDate': '2030-03-02',
            'endDate': '2030-03-04',
            'totalAmount': 1200000.0,
            'vehicle': {'vehicleName': 'Mazda 3'},
          },
        ];
        dio.interceptors.add(
          InterceptorsWrapper(
            onRequest: (request, handler) {
              handler.resolve(
                Response(
                  requestOptions: request,
                  statusCode: 200,
                  data: wrapped ? {'data': rows} : rows,
                ),
              );
            },
          ),
        );
        final item = (await source.getRenterBookings()).single;
        expect(item.id, 7);
        expect(item.endDate.difference(item.startDate).inDays, 2);
        expect(item.totalAmount, 1200000);
        expect(item.vehicle.vehicleName, 'Mazda 3');
      },
    );
  }

  test(
    'Cancellation retries unsupported multipart as JSON with trimmed reason',
    () async {
      final requests = <RequestOptions>[];
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (request, handler) {
            requests.add(request);
            handler.resolve(
              Response(
                requestOptions: request,
                statusCode: requests.length == 1 ? 415 : 200,
              ),
            );
          },
        ),
      );
      await source.cancelBooking(17, reason: '  Đổi lịch  ');
      expect(requests, hasLength(2));
      expect(requests.first.data, isA<FormData>());
      expect(requests.last.path, requests.first.path);
      expect(requests.last.headers['Authorization'], 'Bearer test');
      expect(requests.last.data, {
        'id': 17,
        'bookingId': 17,
        'status': 'CANCELLED',
        'reason': 'Đổi lịch',
      });
    },
  );
}
