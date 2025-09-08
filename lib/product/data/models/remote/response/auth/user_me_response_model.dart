import 'package:equatable/equatable.dart';
import 'package:vexana/vexana.dart';

class UserMeResponseModel extends INetworkModel<UserMeResponseModel>
    with EquatableMixin {
  const UserMeResponseModel({
    this.uid,
    this.email,
    this.username,
  });

  final String? uid;
  final String? email;
  final String? username;

  UserMeResponseModel copyWith({
    String? uid,
    String? email,
    String? username,
  }) {
    return UserMeResponseModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      username: username ?? this.username,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'username': username,
    };
  }

  @override
  String toString() =>
      '''UserMeResponseModel(uid: $uid, email: $email, username: $username)''';

  @override
  List<Object?> get props => [uid, email, username];

  @override
  UserMeResponseModel fromJson(Map<String, dynamic> json) {
    return UserMeResponseModel(
      uid: json['uid']?.toString(),
      email: json['email']?.toString(),
      username: json['username']?.toString(),
    );
  }
}
