import 'package:book_drive_car/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

enum VerificationStatus {
  unverified(
    'UNVERIFIED',
    'Chưa xác minh',
    AppColors.statusAmber,
    Icons.warning_amber_rounded,
  ),
  pending(
    'PENDING',
    'Đang chờ duyệt',
    AppColors.statusBlue,
    Icons.access_time_rounded,
  ),
  verified(
    'VERIFIED',
    'Đã xác minh',
    AppColors.statusGreen,
    Icons.verified_rounded,
  ),
  rejected(
    'REJECTED',
    'Bị từ chối',
    AppColors.statusRed,
    Icons.error_outline_rounded,
  ),
  expired(
    'EXPIRED',
    'GPLX hết hạn',
    AppColors.statusOrange,
    Icons.running_with_errors_rounded,
  );

  final String code;
  final String label;
  final Color color;
  final IconData icon;

  const VerificationStatus(this.code, this.label, this.color, this.icon);

  static VerificationStatus fromString(String? code) {
    if (code == null || code.trim().isEmpty) return VerificationStatus.unverified;
    final upper = code.trim().toUpperCase();

    // 1. Nhóm Đã xác minh (Verified)
    if (upper == 'VERIFIED' ||
        upper == 'APPROVED' ||
        upper == 'SUCCESS' ||
        upper == 'ACTIVE' ||
        upper == 'TRUE' ||
        upper == '1' ||
        upper == 'DA_XAC_MINH' ||
        upper.contains('ĐÃ XÁC') ||
        upper.contains('THANH_CONG')) {
      return VerificationStatus.verified;
    }

    // 2. Nhóm Đang chờ duyệt (Pending)
    if (upper == 'PENDING' ||
        upper == 'WAITING' ||
        upper == 'IN_REVIEW' ||
        upper == 'PROCESSING' ||
        upper == 'CHO_DUYET' ||
        upper.contains('CHỜ')) {
      return VerificationStatus.pending;
    }

    // 3. Nhóm Bị từ chối (Rejected)
    if (upper == 'REJECTED' ||
        upper == 'DENIED' ||
        upper == 'DECLINED' ||
        upper == 'FAILED' ||
        upper == 'TU_CHOI' ||
        upper.contains('TỪ CHỐI')) {
      return VerificationStatus.rejected;
    }

    // 4. Nhóm Hết hạn (Expired)
    if (upper == 'EXPIRED' || upper.contains('HẾT HẠN')) {
      return VerificationStatus.expired;
    }

    return VerificationStatus.values.firstWhere(
      (e) => e.code == upper,
      orElse: () => VerificationStatus.unverified,
    );
  }
}

class VerificationData {
  final VerificationStatus status;
  final String? fullName;
  final String? dob;
  final String? cccdNumber;
  final String? address;
  final String? cccdFrontImage;
  final String? cccdBackImage;
  final String? licenseNumber;
  final String? licenseClass;
  final String? licenseIssueDate;
  final String? licenseExpiryDate;
  final String? licenseFrontImage;
  final String? licenseBackImage;
  final String? selfieImage;
  final String? emergencyContactName;
  final String? emergencyContactPhone;
  final String? emergencyContactRelation;
  final bool hasAgreedTerms;
  final String? rejectionReason;
  final DateTime? submittedAt;
  final DateTime? verifiedAt;

  const VerificationData({
    this.status = VerificationStatus.unverified,
    this.fullName,
    this.dob,
    this.cccdNumber,
    this.address,
    this.cccdFrontImage,
    this.cccdBackImage,
    this.licenseNumber,
    this.licenseClass = 'B2',
    this.licenseIssueDate,
    this.licenseExpiryDate,
    this.licenseFrontImage,
    this.licenseBackImage,
    this.selfieImage,
    this.emergencyContactName,
    this.emergencyContactPhone,
    this.emergencyContactRelation = 'Bố/Mẹ',
    this.hasAgreedTerms = false,
    this.rejectionReason,
    this.submittedAt,
    this.verifiedAt,
  });

  VerificationData copyWith({
    VerificationStatus? status,
    String? fullName,
    String? dob,
    String? cccdNumber,
    String? address,
    String? cccdFrontImage,
    String? cccdBackImage,
    String? licenseNumber,
    String? licenseClass,
    String? licenseIssueDate,
    String? licenseExpiryDate,
    String? licenseFrontImage,
    String? licenseBackImage,
    String? selfieImage,
    String? emergencyContactName,
    String? emergencyContactPhone,
    String? emergencyContactRelation,
    bool? hasAgreedTerms,
    String? rejectionReason,
    DateTime? submittedAt,
    DateTime? verifiedAt,
  }) {
    return VerificationData(
      status: status ?? this.status,
      fullName: fullName ?? this.fullName,
      dob: dob ?? this.dob,
      cccdNumber: cccdNumber ?? this.cccdNumber,
      address: address ?? this.address,
      cccdFrontImage: cccdFrontImage ?? this.cccdFrontImage,
      cccdBackImage: cccdBackImage ?? this.cccdBackImage,
      licenseNumber: licenseNumber ?? this.licenseNumber,
      licenseClass: licenseClass ?? this.licenseClass,
      licenseIssueDate: licenseIssueDate ?? this.licenseIssueDate,
      licenseExpiryDate: licenseExpiryDate ?? this.licenseExpiryDate,
      licenseFrontImage: licenseFrontImage ?? this.licenseFrontImage,
      licenseBackImage: licenseBackImage ?? this.licenseBackImage,
      selfieImage: selfieImage ?? this.selfieImage,
      emergencyContactName: emergencyContactName ?? this.emergencyContactName,
      emergencyContactPhone:
          emergencyContactPhone ?? this.emergencyContactPhone,
      emergencyContactRelation:
          emergencyContactRelation ?? this.emergencyContactRelation,
      hasAgreedTerms: hasAgreedTerms ?? this.hasAgreedTerms,
      rejectionReason: rejectionReason ?? this.rejectionReason,
      submittedAt: submittedAt ?? this.submittedAt,
      verifiedAt: verifiedAt ?? this.verifiedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status.code,
      'fullName': fullName,
      'dob': dob,
      'cccdNumber': cccdNumber,
      'address': address,
      'cccdFrontImage': cccdFrontImage,
      'cccdBackImage': cccdBackImage,
      'licenseNumber': licenseNumber,
      'licenseClass': licenseClass,
      'licenseIssueDate': licenseIssueDate,
      'licenseExpiryDate': licenseExpiryDate,
      'licenseFrontImage': licenseFrontImage,
      'licenseBackImage': licenseBackImage,
      'selfieImage': selfieImage,
      'emergencyContactName': emergencyContactName,
      'emergencyContactPhone': emergencyContactPhone,
      'emergencyContactRelation': emergencyContactRelation,
      'hasAgreedTerms': hasAgreedTerms,
      'rejectionReason': rejectionReason,
      'submittedAt': submittedAt?.toIso8601String(),
      'verifiedAt': verifiedAt?.toIso8601String(),
    };
  }

  factory VerificationData.fromJson(Map<String, dynamic> json) {
    return VerificationData(
      status: VerificationStatus.fromString(json['status'] as String?),
      fullName: json['fullName'] as String?,
      dob: json['dob'] as String?,
      cccdNumber: json['cccdNumber'] as String?,
      address: json['address'] as String?,
      cccdFrontImage: json['cccdFrontImage'] as String?,
      cccdBackImage: json['cccdBackImage'] as String?,
      licenseNumber: json['licenseNumber'] as String?,
      licenseClass: json['licenseClass'] as String? ?? 'B2',
      licenseIssueDate: json['licenseIssueDate'] as String?,
      licenseExpiryDate: json['licenseExpiryDate'] as String?,
      licenseFrontImage: json['licenseFrontImage'] as String?,
      licenseBackImage: json['licenseBackImage'] as String?,
      selfieImage: json['selfieImage'] as String?,
      emergencyContactName: json['emergencyContactName'] as String?,
      emergencyContactPhone: json['emergencyContactPhone'] as String?,
      emergencyContactRelation:
          json['emergencyContactRelation'] as String? ?? 'Bố/Mẹ',
      hasAgreedTerms: json['hasAgreedTerms'] as bool? ?? false,
      rejectionReason: json['rejectionReason'] as String?,
      submittedAt: json['submittedAt'] != null
          ? DateTime.tryParse(json['submittedAt'] as String)
          : null,
      verifiedAt: json['verifiedAt'] != null
          ? DateTime.tryParse(json['verifiedAt'] as String)
          : null,
    );
  }
}
