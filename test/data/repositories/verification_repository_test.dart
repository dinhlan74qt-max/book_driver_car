import 'package:book_drive_car/features/home/domain/repositories/booking_repository.dart';
import 'package:book_drive_car/features/profile/data/datasources/verification_local_datasource.dart';
import 'package:book_drive_car/features/profile/data/datasources/verification_remote_data_source.dart';
import 'package:book_drive_car/features/profile/data/repositories/verification_repository_impl.dart';
import 'package:book_drive_car/features/profile/domain/entities/verification_entity.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import '../../helpers/test_helper.dart';

class _Bookings extends Mock implements BookingRepository {}

class _Local extends Mock implements VerificationLocalDataSource {}

class _Remote extends Mock implements VerificationRemoteDataSource {}

class _Dio extends Mock implements Dio {}

void main() {
  test(
    'Offline cached verification can be displayed but cannot authorize registration',
    () async {
      final local = _Local();
      final bookings = _Bookings();
      final storage = MockUserLocalStorage();
      when(local.getVerificationData).thenAnswer(
        (_) async =>
            const VerificationData(status: VerificationStatus.verified),
      );
      when(bookings.checkVerified).thenThrow(Exception('offline'));
      when(storage.getToken).thenThrow(Exception('offline'));
      final repository = VerificationRepositoryImpl(
        localDataSource: local,
        remoteDataSource: _Remote(),
        dio: _Dio(),
        userLocalStorage: storage,
        bookingRepository: bookings,
      );
      expect(
        (await repository.syncVerification()).status,
        VerificationStatus.verified,
      );
      await expectLater(
        repository.syncVerification(requireRemote: true),
        throwsStateError,
      );
    },
  );
}
