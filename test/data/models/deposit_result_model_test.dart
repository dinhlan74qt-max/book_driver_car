import 'package:book_drive_car/features/wallet/data/models/deposit_result_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const url = 'https://example.org/qr.png';
  test('VietQR preserves codes with leading zeros', () {
    expect(
      DepositResultModel.fromJson({
        'qrCodeUrl': url,
        'transactionCode': ' 0012 ',
      }).transactionCode,
      '0012',
    );
  });
  for (final data in <Map<String, dynamic>>[
    {},
    {'qrCodeUrl': null, 'transactionCode': 'a'},
    {'qrCodeUrl': url, 'transactionCode': ' '},
    {'qrCodeUrl': 42, 'transactionCode': 'a'},
    {'qrCodeUrl': 'broken', 'transactionCode': 'a'},
  ]) {
    test('Reject malformed VietQR $data', () {
      expect(
        () => DepositResultModel.fromJson(data),
        throwsA(
          isA<Exception>().having(
            (e) => e.toString(),
            'message',
            contains('VietQR'),
          ),
        ),
      );
    });
  }
}
