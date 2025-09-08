import 'package:equatable/equatable.dart';
import 'package:notes_app/product/utils/constants/enums/category_enum.dart';

final class LocaleCategoryModel extends Equatable {
  const LocaleCategoryModel({
    this.categoryId,
    this.title,
    this.categoryCode,
    this.createdAt,
    this.noteCount,
  });

  factory LocaleCategoryModel.fromJson(Map<dynamic, dynamic> json) {
    return LocaleCategoryModel(
      categoryId: json['categoryId']?.toString(),
      title: json['title']?.toString(),
      categoryCode: CategoryEnum.fromCode(json['categoryCode']?.toString()),
      createdAt: json['createdAt']?.toString(),
      noteCount: int.tryParse(json['noteCount']?.toString() ?? '0'),
    );
  }
  final String? categoryId;
  final String? title;
  final CategoryEnum? categoryCode;
  final String? createdAt;
  final int? noteCount;

  LocaleCategoryModel copyWith({
    String? categoryId,
    String? title,
    CategoryEnum? categoryCode,
    String? createdAt,
    int? noteCount,
  }) {
    return LocaleCategoryModel(
      categoryId: categoryId ?? this.categoryId,
      title: title ?? this.title,
      categoryCode: categoryCode ?? this.categoryCode,
      createdAt: createdAt ?? this.createdAt,
      noteCount: noteCount ?? this.noteCount,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'categoryId': categoryId,
      'title': title,
      'categoryCode': categoryCode?.code,
      'createdAt': createdAt,
      'noteCount': noteCount,
    };
  }

  @override
  String toString() {
    return '''LocaleCategoryModel(categoryId: $categoryId, title: $title, categoryCode: $categoryCode, createdAt: $createdAt, noteCount: $noteCount)''';
  }

  @override
  List<Object?> get props {
    return [
      categoryId,
      title,
      categoryCode,
      createdAt,
      noteCount,
    ];
  }
}
