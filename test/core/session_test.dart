import 'dart:convert';
import 'package:book_drive_car/core/storage/user_local_storage.dart';
import 'package:book_drive_car/features/profile/data/datasources/verification_local_datasource.dart';
import 'package:book_drive_car/features/profile/domain/entities/verification_entity.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../helpers/test_helper.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final storage = UserLocalStorage();
  final kyc = VerificationLocalDataSource();
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferences.setMockInitialValues({});
  });

  test(
    'Migrates legacy session and KYC, logout retains welcome flag',
    () async {
      SharedPreferences.setMockInitialValues({
        'auth_token': 'old',
        'auth_token_type': 'Bearer',
        'auth_user': jsonEncode({
          'id': 1,
          'fullname': 'A',
          'email': 'a@example.com',
          'phone': '123',
          'role': 'USER',
        }),
        'user_verification_data_v1': jsonEncode(
          const VerificationData(status: VerificationStatus.verified).toJson(),
        ),
        'welcome_seen': true,
      });
      expect(await Future.wait([storage.getAuthHeader(), storage.getToken()]), [
        'Bearer old',
        'old',
      ]);
      expect((await storage.getUser())?.fullname, 'A');
      expect(
        (await kyc.getVerificationData()).status,
        VerificationStatus.verified,
      );
      expect((await SharedPreferences.getInstance()).getKeys(), {
        'welcome_seen',
      });
      await storage.clear();
      expect(await storage.isLoggedIn(), false);
      expect(
        (await kyc.getVerificationData()).status,
        VerificationStatus.unverified,
      );
      expect(await storage.hasSeenWelcome(), true);
    },
  );

  test(
    'Updating profile preserves secure token and logout wins concurrent update',
    () async {
      await storage.saveSession(
        token: 'new',
        tokenType: ' ',
        user: testUserEntity,
      );
      await storage.updateUser(fullname: 'Updated');
      expect((await storage.getUser())?.fullname, 'Updated');
      expect(await storage.getAuthHeader(), 'Bearer new');
      expect((await SharedPreferences.getInstance()).getKeys(), isEmpty);
      await Future.wait([storage.clear(), storage.updateUser(phone: '123')]);
      expect(await storage.getUser(), isNull);
      expect(await storage.getAuthHeader(), isNull);
    },
  );
}
