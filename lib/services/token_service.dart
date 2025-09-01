import 'package:authentication/Auth/constant.dart';

class TokenService {
  static final TokenService _instance = TokenService._internal();
  TokenData? _currentTokenData;
  factory TokenService() {
    return _instance;
  }
  TokenService._internal();
  void setTokenData(TokenData tokendata) {
    _currentTokenData = tokendata;
  }

  TokenData? getTokenData() {
    return _currentTokenData;
  }

  void clearTokenData() {
    _currentTokenData = null;
  }

  bool isLoggedIn() {
    return _currentTokenData != null;
  }

  String? getUserRole() {
    return _currentTokenData?.roleName;
  }

  String? getUserId() {
    return _currentTokenData?.userId;
  }

  // Get username
  String? getUsername() {
    return _currentTokenData?.userName;
  }

  String? getRoleId() {
    return _currentTokenData?.roleId;
  }

  // Get token
  String? getToken() {
    return _currentTokenData?.token;
  }
}
