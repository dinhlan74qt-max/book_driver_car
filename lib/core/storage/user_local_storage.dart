import 'dart:convert';
import 'package:book_drive_car/core/storage/secure_record.dart';
import 'package:synchronized/synchronized.dart';
import 'package:book_drive_car/features/auth/domain/entities/user_entity.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@lazySingleton
class UserLocalStorage {
  static const String _token = 'auth_token';
  static const String _tokenType = 'auth_token_type';
  static const String _user = 'auth_user';
  static const String _welcomeSeen = 'welcome_seen';
  static const String _localAvatarIndex = 'profile_local_avatar_index';

  /// Lấy index avatar đã lưu tại local (mặc định 0)
  Future<int> getLocalAvatarIndex() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_localAvatarIndex) ?? 0;
  }

  /// Lưu index avatar tại local (không đồng bộ server)
  Future<void> saveLocalAvatarIndex(int index) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_localAvatarIndex, index);
  }

  /// Lưu toàn bộ thông tin đăng nhập (gọi ngay sau khi login thành công)
  Future<void> saveSession({
    required String token,
    required String tokenType,
    required UserEntity user,
  }) async {
    await _sessionLock.synchronized(
      () => _session.write(
        jsonEncode({
          _token: token,
          _tokenType: tokenType,
          _user: _userToMap(user),
        }),
      ),
    );
  }

  static final _sessionLock = Lock();
  static final _session = SecureRecord('session_v1', [
    _token,
    _tokenType,
    _user,
  ]);

  Future<Map<String, dynamic>?> _readSession() async {
    final raw = await _session.read((prefs) {
      final token = prefs.getString(_token);
      final user = prefs.getString(_user);
      if (token == null || token.isEmpty || user == null) return null;
      try {
        return jsonEncode({
          _token: token,
          _tokenType: prefs.getString(_tokenType) ?? 'Bearer',
          _user: jsonDecode(user),
        });
      } on FormatException {
        return null;
      }
    });
    return raw == null ? null : jsonDecode(raw) as Map<String, dynamic>;
  }

  Future<void> markWelcomeSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_welcomeSeen, true);
  }

  Future<bool> hasSeenWelcome() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_welcomeSeen) ?? false;
  }

  /// Lấy token hiện tại (dùng để gắn vào header Authorization khi gọi API khác)
  Future<String?> getToken() async => (await _readSession())?[_token];

  Future<String?> getTokenType() async => (await _readSession())?[_tokenType];

  Future<String?> getAuthHeader() async {
    final session = await _readSession();
    final token = session?[_token] as String?;
    if (token == null || token.isEmpty) return null;
    final type = (session?[_tokenType] as String?)?.trim();
    return "${type == null || type.isEmpty ? 'Bearer' : type} $token";
  }

  Future<UserEntity?> getUser() async {
    final user = (await _readSession())?[_user];
    return user == null ? null : _userFromMap(user);
  }

  Future<bool> isLoggedIn() async {
    try {
      return (await getToken())?.isNotEmpty ?? false;
    } on Exception {
      // Storage may be unavailable after device restore. Keep login accessible.
      return false;
    }
  }

  /// Cập nhật một phần thông tin user (ví dụ sau khi user sửa profile,
  /// thêm cccd/address/avatar mà lúc đăng nhập đang null)
  Future<void> updateUser({
    String? fullname,
    String? phone,
    String? cccd,
    String? address,
    String? avatar,
  }) => _sessionLock.synchronized(() async {
    final session = await _readSession();
    if (session == null) return;
    final current = _userFromMap(session[_user]);

    final updated = UserEntity(
      id: current.id,
      fullname: fullname ?? current.fullname,
      email: current
          .email, // email không cho sửa qua hàm này (thường phải xác thực riêng)
      phone: phone ?? current.phone,
      cccd: cccd ?? current.cccd,
      address: address ?? current.address,
      avatar: avatar ?? current.avatar,
      role: current.role,
    );

    session[_user] = _userToMap(updated);
    await _session.write(jsonEncode(session));
  });

  Future<void> clear() => _sessionLock.synchronized(() async {
    await SecureRecord.kyc.clear();
    await _session.clear();
  });

  Map<String, dynamic> _userToMap(UserEntity user) {
    return {
      'id': user.id,
      'fullname': user.fullname,
      'email': user.email,
      'phone': user.phone,
      'cccd': user.cccd,
      'address': user.address,
      'avatar': user.avatar,
      'role': user.role,
    };
  }

  UserEntity _userFromMap(Map<String, dynamic> map) {
    return UserEntity(
      id: map['id'],
      fullname: map['fullname'],
      email: map['email'],
      phone: map['phone'],
      cccd: map['cccd'],
      address: map['address'],
      avatar: map['avatar'],
      role: map['role'],
    );
  }
}
