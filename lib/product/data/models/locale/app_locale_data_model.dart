import 'package:equatable/equatable.dart';
import 'package:hive_ce/hive.dart';
import 'package:notes_app/product/data/models/locale/token_model.dart';

// part 'app_locale_data_model.g.dart';

final class AppLocalDataModel extends Equatable {
  const AppLocalDataModel({
    this.isFirstTime = true,
    this.tokenModel = const TokenModel(),
  });

  factory AppLocalDataModel.fromJson(Map<dynamic, dynamic> json) {
    return AppLocalDataModel(
      isFirstTime: json['isFirstTime'] is! bool || json['isFirstTime'] as bool,
      tokenModel: json['token'] != null
          ? TokenModel.fromJson(json['token'] as Map<dynamic, dynamic>)
          : const TokenModel(),
    );
  }
  @HiveField(0)
  final bool isFirstTime;
  final TokenModel tokenModel;

  AppLocalDataModel copyWith({
    bool? isFirstTime,
    TokenModel? tokenModel,
  }) {
    return AppLocalDataModel(
      isFirstTime: isFirstTime ?? this.isFirstTime,
      tokenModel: tokenModel ?? this.tokenModel,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isFirstTime': isFirstTime,
      'token': tokenModel.toJson(),
    };
  }

  @override
  List<Object?> get props => [isFirstTime, tokenModel];
}
