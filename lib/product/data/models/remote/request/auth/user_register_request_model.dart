import 'package:equatable/equatable.dart';
import 'package:vexana/vexana.dart';

class UserRegisterRequestModel extends INetworkModel<UserRegisterRequestModel>
    with EquatableMixin {
  const UserRegisterRequestModel({
    required this.username,
    required this.email,
    required this.password,
  });

  final String? username;
  final String? email;
  final String? password;

  UserRegisterRequestModel copyWith({
    String? username,
    String? email,
    String? password,
  }) {
    return UserRegisterRequestModel(
      username: username ?? this.username,
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'email': email,
      'password': password,
    };
  }

  @override
  String toString() =>
      '''UserRegisterRequestModel(username: $username, email: $email, password: $password)''';

  @override
  List<Object?> get props => [username, email, password];

  @override
  UserRegisterRequestModel fromJson(Map<String, dynamic> json) {
    return UserRegisterRequestModel(
      username: json['username']?.toString(),
      email: json['email']?.toString(),
      password: json['password']?.toString(),
    );
  }
}
