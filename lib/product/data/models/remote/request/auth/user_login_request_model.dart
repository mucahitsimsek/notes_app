import 'package:equatable/equatable.dart';
import 'package:vexana/vexana.dart';

class UserLoginRequestModel extends INetworkModel<UserLoginRequestModel>
    with EquatableMixin {
  const UserLoginRequestModel({
    required this.email,
    required this.password,
  });
  final String email;
  final String password;

  UserLoginRequestModel copyWith({
    String? email,
    String? password,
  }) {
    return UserLoginRequestModel(
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
    };
  }

  @override
  String toString() =>
      '''UserLoginRequestModel(email: $email, password: $password)''';

  @override
  List<Object> get props => [email, password];

  @override
  UserLoginRequestModel fromJson(Map<String, dynamic> json) {
    return UserLoginRequestModel(
      email: json['email'] as String,
      password: json['password'] as String,
    );
  }
}
