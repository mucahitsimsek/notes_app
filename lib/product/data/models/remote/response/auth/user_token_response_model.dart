import 'package:equatable/equatable.dart';
import 'package:vexana/vexana.dart';

class UserTokenResponseModel extends INetworkModel<UserTokenResponseModel>
    with EquatableMixin {
  const UserTokenResponseModel({
    this.token,
    this.refreshToken,
    this.uid,
    this.email,
    this.username,
  });

  final String? uid;
  final String? email;
  final String? username;
  final String? token;
  final String? refreshToken;

  UserTokenResponseModel copyWith({
    String? uid,
    String? email,
    String? username,
    String? token,
    String? refreshToken,
  }) {
    return UserTokenResponseModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      username: username ?? this.username,
      token: token ?? this.token,
      refreshToken: refreshToken ?? this.refreshToken,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'username': username,
      'token': token,
      'refreshToken': refreshToken,
    };
  }

  @override
  String toString() {
    return '''UserTokenResponseModel(uid: $uid, email: $email, username: $username, token: $token, refreshToken: $refreshToken)''';
  }

  @override
  List<Object?> get props {
    return [
      uid,
      email,
      username,
      token,
      refreshToken,
    ];
  }

  @override
  UserTokenResponseModel fromJson(Map<String, dynamic> json) {
    return UserTokenResponseModel(
      uid: json['uid']?.toString(),
      email: json['email']?.toString(),
      username: json['username']?.toString(),
      token: json['token']?.toString(),
      refreshToken: json['refreshToken']?.toString(),
    );
  }
}
