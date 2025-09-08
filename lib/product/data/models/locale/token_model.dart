import 'package:equatable/equatable.dart';

class TokenModel extends Equatable {
  const TokenModel({
    this.token,
    this.refreshToken,
    this.username,
  });

  factory TokenModel.fromJson(Map<dynamic, dynamic> json) {
    return TokenModel(
      token: json['token']?.toString(),
      refreshToken: json['refreshToken']?.toString(),
      username: json['username']?.toString(),
    );
  }

  final String? token;
  final String? refreshToken;
  final String? username;

  TokenModel copyWith({
    String? token,
    String? refreshToken,
    String? username,
  }) {
    return TokenModel(
      token: token ?? this.token,
      refreshToken: refreshToken ?? this.refreshToken,
      username: username ?? this.username,
    );
  }

  Map<String, dynamic> toJson() {
    return {'token': token, 'refreshToken': refreshToken, 'username': username};
  }

  @override
  String toString() =>
      '''TokenModel(token: $token, refreshToken: $refreshToken, username: $username)''';

  @override
  List<Object?> get props => [token, refreshToken, username];
}
