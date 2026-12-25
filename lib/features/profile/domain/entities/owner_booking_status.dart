import 'package:book_drive_car/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

enum BookingStatus {
  pending('PENDING', 'Chờ duyệt', AppColors.statusAmber, Icons.hourglass_top_rounded),
  approved('APPROVED', 'Đã duyệt', AppColors.statusBlue, Icons.check_circle_outline_rounded),
  rejected('REJECTED', 'Đã từ chối', AppColors.statusRed, Icons.cancel_outlined),
  renting('RENTING', 'Đang thuê', AppColors.statusPurple, Icons.directions_car_rounded),
  completed('COMPLETED', 'Hoàn thành', AppColors.statusGreen, Icons.verified_rounded),
  cancelled('CANCELLED', 'Đã huỷ', AppColors.statusGrey, Icons.block_rounded);

  final String code;
  final String label;
  final Color color;
  final IconData icon;

  const BookingStatus(this.code, this.label, this.color, this.icon);

  static BookingStatus fromString(String? code) {
    return BookingStatus.values.firstWhere(
      (e) => e.code == code?.toUpperCase(),
      orElse: () => BookingStatus.pending,
    );
  }
}
