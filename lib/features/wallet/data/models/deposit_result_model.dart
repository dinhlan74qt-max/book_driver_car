import '../../domain/entities/deposit_result_entity.dart';

class DepositResultModel extends DepositResultEntity {
  DepositResultModel({
    required super.qrCodeUrl,
    required super.transactionCode,
  });

  factory DepositResultModel.fromJson(Map<String, dynamic> json) {
    final url = json['qrCodeUrl'];
    final code = json['transactionCode'];
    final uri = url is String ? Uri.tryParse(url.trim()) : null;
    if (uri == null ||
        !{'https', 'http'}.contains(uri.scheme) ||
        uri.host.isEmpty ||
        (code is! String && code is! int) ||
        code.toString().trim().isEmpty) {
      throw Exception('Thông tin VietQR không hợp lệ. Vui lòng thử lại.');
    }
    return DepositResultModel(
      qrCodeUrl: uri.toString(),
      transactionCode: code.toString().trim(),
    );
  }
}