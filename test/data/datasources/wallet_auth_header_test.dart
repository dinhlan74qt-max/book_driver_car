import 'package:book_drive_car/features/wallet/data/datasources/wallet_remote_data_source.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/test_helper.dart';

void main() {
  for (final header in [null, 'Bearer test']) {
    test(
      'Wallet includes Authorization only when present (signed in: ${header != null})',
      () async {
        final storage = MockUserLocalStorage();
        when(storage.getAuthHeader).thenAnswer((_) async => header);
        final dio = Dio();
        addTearDown(dio.close);
        late Map<String, dynamic> headers;
        dio.interceptors.add(
          InterceptorsWrapper(
            onRequest: (options, handler) {
              headers = options.headers;
              handler.resolve(
                Response(
                  requestOptions: options,
                  statusCode: 200,
                  data: {'id': 1, 'balance': 50000},
                ),
              );
            },
          ),
        );

        final wallet = await WalletRemoteDataSourceImpl(
          dio,
          storage,
        ).getMyWallet();
        expect(wallet.balance, 50000);
        expect(headers.containsKey('Authorization'), header != null);
        expect(headers['Authorization'], header);
      },
    );
  }
}
