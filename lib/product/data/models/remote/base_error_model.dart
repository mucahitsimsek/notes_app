import 'package:equatable/equatable.dart';
import 'package:vexana/vexana.dart';

final class BaseErrorModel extends INetworkModel<BaseErrorModel>
    with EquatableMixin {
  const BaseErrorModel({
    required this.detail,
  });

  final Detail detail;

  BaseErrorModel copyWith({
    Detail? detail,
  }) {
    return BaseErrorModel(
      detail: detail ?? this.detail,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'detail': detail.toJson(),
    };
  }

  @override
  String toString() => '''BaseErrorModel(detail: $detail)''';

  @override
  List<Object> get props => [detail];

  @override
  BaseErrorModel fromJson(Map<String, dynamic> json) {
    if (json['detail'] == null) {
      return BaseErrorModel(detail: detail);
    }
    return BaseErrorModel(
      detail: Detail.fromJson(json['detail'] as Map<String, dynamic>),
    );
  }
}

final class Detail extends Equatable {
  const Detail({
    this.message,
    this.code,
  });

  factory Detail.fromJson(Map<String, dynamic> json) {
    return Detail(
      message: json['message']?.toString(),
      code: json['code']?.toString(),
    );
  }

  final String? message;
  final String? code;

  Detail copyWith({
    String? message,
    String? code,
  }) {
    return Detail(
      message: message ?? this.message,
      code: code ?? this.code,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'code': code,
    };
  }

  @override
  String toString() => '''Detail(message: $message, code: $code)''';

  @override
  List<Object?> get props => [message, code];
}
