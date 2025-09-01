class TokenData {
  final String userName;
  final String roleId;
  final String userId;
  final String roleName;
  final String email;
  final String token;
  TokenData({
    required this.userName,
    required this.roleId,
    required this.userId,
    required this.roleName,
    required this.email,
    required this.token,
  });
  factory TokenData.fromJson(Map<String, dynamic> json) {
    return TokenData(
      userName: json['UserName'] ?? '',
      roleId: json['RoleId'] ?? '',
      userId: json['UserId'] ?? '',
      roleName: json['RoleName'] ?? '',
      email: json['Email'] ?? '',
      token: json['token'] ?? '',
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'UserName': userName,
      'RoleId': roleId,
      'UserId': userId,
      'RoleName': roleName,
      'Email': email,
      'token': token,
    };
  }

  @override
  String toString() {
    return 'TokenData{userName: $userName, roleId: $roleId, userId: $userId, roleName: $roleName, email: $email, token: $token}';
  }
}
