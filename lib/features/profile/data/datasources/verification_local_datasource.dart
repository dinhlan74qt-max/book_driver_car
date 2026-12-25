import 'dart:convert';
import 'package:book_drive_car/features/profile/domain/entities/verification_entity.dart';
import 'package:book_drive_car/core/storage/secure_record.dart';

class VerificationLocalDataSource {
  static final _record = SecureRecord.kyc;

  Future<VerificationData> getVerificationData() async {
    final jsonStr = await _record.read(
      (prefs) => prefs.getString(SecureRecord.legacyKycKey),
    );
    if (jsonStr == null || jsonStr.isEmpty) {
      return const VerificationData(status: VerificationStatus.unverified);
    }
    try {
      final map = json.decode(jsonStr) as Map<String, dynamic>;
      return VerificationData.fromJson(map);
    } catch (_) {
      return const VerificationData(status: VerificationStatus.unverified);
    }
  }

  Future<void> saveVerificationData(VerificationData data) async {
    final jsonStr = json.encode(data.toJson());
    await _record.write(jsonStr);
  }

  Future<void> updateStatus(
    VerificationStatus status, {
    String? rejectionReason,
  }) async {
    final current = await getVerificationData();
    final updated = current.copyWith(
      status: status,
      rejectionReason: rejectionReason,
      verifiedAt: status == VerificationStatus.verified
          ? DateTime.now()
          : current.verifiedAt,
    );
    await saveVerificationData(updated);
  }

  Future<void> clear() async {
    await _record.clear();
  }
}
