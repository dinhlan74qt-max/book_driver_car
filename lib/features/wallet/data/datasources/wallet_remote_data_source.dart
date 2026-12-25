import 'dart:async';

import 'package:book_drive_car/features/wallet/domain/entities/withdraw_request_entity.dart';
import 'package:book_drive_car/shared/constants/api_constants.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/storage/user_local_storage.dart';
import '../models/deposit_result_model.dart';
import '../models/wallet_history_model.dart';
import '../models/wallet_model.dart';

abstract class WalletRemoteDataSource {
  Future<WalletModel> getMyWallet();
  Future<DepositResultModel> deposit(int amount);
  Future<List<WalletHistoryModel>> getMyWalletHistory();
  Future<String> withdraw(WithdrawRequestEntity request); 
}

@LazySingleton(as: WalletRemoteDataSource)
class WalletRemoteDataSourceImpl implements WalletRemoteDataSource {
  final Dio dio;
  final UserLocalStorage userLocalStorage;

  WalletRemoteDataSourceImpl(this.dio, this.userLocalStorage);

  Future<Options> _authOptions() async {
    final authHeader = await userLocalStorage.getAuthHeader();
    return Options(
      headers: {'Authorization': ?authHeader},
      validateStatus: (_) => true,
    );
  }

  String _extractErrorMessage(dynamic data, {required String fallback}) {
    if (data is Map<String, dynamic>) {
      final message = data['message'] ?? data['error'] ?? data['detail'];
      if (message is String && message.trim().isNotEmpty) {
        return message;
      }
    } else if (data is String && data.trim().isNotEmpty) {
      return data;
    }

    return fallback;
  }

  @override
  Future<WalletModel> getMyWallet() async {
    try {
      final response = await dio.get(
        ApiConstants.myWallet,
        options: await _authOptions(),
      ).timeout(
        const Duration(seconds: 12),
        onTimeout: () {
          throw TimeoutException('Yeu cau tai vi bi timeout');
        },
      );

      final data = response.data;
      if (response.statusCode == 200) {
        final raw = data is Map<String, dynamic>
            ? (data["data"] ?? data)
            : data;
        if (raw is Map<String, dynamic>) {
          return WalletModel.fromJson(raw);
        }
        // Nếu raw không phải Map, parse empty wallet
        return WalletModel(id: 0, balance: 0);
      }

      final message = _extractErrorMessage(
        data,
        fallback: 'Lấy thông tin ví thất bại',
      );
      debugPrint(
        '[WalletRemoteDataSource][getMyWallet] HTTP ${response.statusCode}: $message',
      );
      debugPrint('[WalletRemoteDataSource][getMyWallet] response.data = $data');
      throw Exception(message);
    } on DioException catch (e) {
      debugPrint(
        '[WalletRemoteDataSource][getMyWallet] DioException: ${e.message}',
      );
      debugPrint(
        '[WalletRemoteDataSource][getMyWallet] statusCode = ${e.response?.statusCode}',
      );
      debugPrint(
        '[WalletRemoteDataSource][getMyWallet] response.data = ${e.response?.data}',
      );
      rethrow;
    } catch (e) {
      debugPrint('[WalletRemoteDataSource][getMyWallet] Error: $e');
      rethrow;
    }
  }

  @override
  Future<DepositResultModel> deposit(int amount) async {
    final options = await _authOptions();
    if (options.headers?['Authorization'] == null) {
      throw Exception('Vui lòng đăng nhập lại để nạp tiền.');
    }

    final response = await dio.post(
      ApiConstants.deposits,
      data: {"amount": amount},
      options: options,
    );

    final data = response.data;
    if (response.statusCode == 200 || response.statusCode == 201) {
      final raw = data is Map<String, dynamic>
          ? (data["data"] ?? data)
          : data;
      if (raw is Map<String, dynamic>) {
        return DepositResultModel.fromJson(raw);
      }
      throw Exception('Kết quả nạp tiền không hợp lệ');
    }

    final message = _extractErrorMessage(
      data,
      fallback: 'Nạp tiền thất bại (${response.statusCode})',
    );
    throw Exception(message);
  }

  @override
  Future<List<WalletHistoryModel>> getMyWalletHistory() async {
    try {
      final response = await dio.get(
        '${ApiConstants.myWallet}/history',
        options: await _authOptions(),
      ).timeout(
        const Duration(seconds: 12),
        onTimeout: () {
          throw TimeoutException('Yeu cau tai lich su giao dich bi timeout');
        },
      );

      final data = response.data;
      if (response.statusCode == 200) {
        final rawList = data is Map<String, dynamic> ? data['data'] : null;
        if (rawList is List) {
          return rawList
              .whereType<Map>()
              .map(
                (item) => WalletHistoryModel.fromJson(
                  Map<String, dynamic>.from(item),
                ),
              )
              .toList();
        }
        return [];
      }

      final message = _extractErrorMessage(
        data,
        fallback: 'Không thể tải lịch sử giao dịch',
      );
      debugPrint(
        '[WalletRemoteDataSource][getMyWalletHistory] HTTP ${response.statusCode}: $message',
      );
      debugPrint(
        '[WalletRemoteDataSource][getMyWalletHistory] response.data = $data',
      );
      throw Exception(message);
    } on DioException catch (e) {
      debugPrint(
        '[WalletRemoteDataSource][getMyWalletHistory] DioException: ${e.message}',
      );
      debugPrint(
        '[WalletRemoteDataSource][getMyWalletHistory] statusCode = ${e.response?.statusCode}',
      );
      debugPrint(
        '[WalletRemoteDataSource][getMyWalletHistory] response.data = ${e.response?.data}',
      );
      rethrow;
    } catch (e) {
      debugPrint('[WalletRemoteDataSource][getMyWalletHistory] Error: $e');
      rethrow;
    }
  }

  @override
  Future<String> withdraw(WithdrawRequestEntity request) async {
    try {
      final response = await dio
          .post(
            ApiConstants.withdraw,
            data: {
              "amount": request.amount,
              "bankName": request.bankName,
              "bankAccount": request.bankAccount,
              "accountHolder": request.accountHolder,
            },
            options: await _authOptions(),
          )
          .timeout(
            const Duration(seconds: 15),
            onTimeout: () {
              throw TimeoutException('Yeu cau rut tien bi timeout');
            },
          );

      final data = response.data;
      if (response.statusCode == 200 || response.statusCode == 201) {
        if (data is Map<String, dynamic>) {
          final message = data["message"];
          if (message is String && message.trim().isNotEmpty) {
            return message;
          }
        }
        return 'Tạo lệnh rút tiền thành công';
      }

      final message = _extractErrorMessage(
        data,
        fallback: 'Rút tiền thất bại (${response.statusCode})',
      );
      debugPrint(
        '[WalletRemoteDataSource][withdraw] HTTP ${response.statusCode}: $message',
      );
      debugPrint('[WalletRemoteDataSource][withdraw] response.data = $data');
      throw Exception(message);
    } on TimeoutException catch (e) {
      debugPrint('[WalletRemoteDataSource][withdraw] TimeoutException: $e');
      throw Exception('Yêu cầu rút tiền quá lâu. Vui lòng thử lại.');
    } on DioException catch (e) {
      debugPrint('[WalletRemoteDataSource][withdraw] DioException: ${e.message}');
      debugPrint('[WalletRemoteDataSource][withdraw] statusCode = ${e.response?.statusCode}');
      debugPrint('[WalletRemoteDataSource][withdraw] response.data = ${e.response?.data}');
      throw Exception(
        _extractErrorMessage(
          e.response?.data,
          fallback: 'Không thể tạo lệnh rút tiền',
        ),
      );
    } catch (e) {
      debugPrint('[WalletRemoteDataSource][withdraw] Error: $e');
      rethrow;
    }
  }
}

