import 'package:equatable/equatable.dart';
import 'package:notes_app/product/utils/constants/enums/category_enum.dart';
import 'package:vexana/vexana.dart';

final class CategoryResponseModel extends INetworkModel<CategoryResponseModel>
    with EquatableMixin {
  const CategoryResponseModel({
    this.categoryId,
    this.title,
    this.categoryCode,
    this.createdAt,
    this.noteCount,
  });

  final String? categoryId;
  final String? title;
  final CategoryEnum? categoryCode;
  final String? createdAt;
  final int? noteCount;

  CategoryResponseModel copyWith({
    String? categoryId,
    String? title,
    CategoryEnum? categoryCode,
    String? createdAt,
    int? noteCount,
  }) {
    return CategoryResponseModel(
      categoryId: categoryId ?? this.categoryId,
      title: title ?? this.title,
      categoryCode: categoryCode ?? this.categoryCode,
      createdAt: createdAt ?? this.createdAt,
      noteCount: noteCount ?? this.noteCount,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'categoryId': categoryId,
      'title': title,
      'categoryCode': categoryCode,
      'createdAt': createdAt,
      'noteCount': noteCount,
    };
  }

  @override
  String toString() {
    return '''CategoryResponseModel(categoryId: $categoryId, title: $title, categoryCode: $categoryCode, createdAt: $createdAt, noteCount: $noteCount)''';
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

  @override
  CategoryResponseModel fromJson(Map<String, dynamic> json) {
    return CategoryResponseModel(
      categoryId: json['categoryId']?.toString(),
      title: json['title']?.toString(),
      categoryCode: CategoryEnum.fromCode(json['categoryCode']?.toString()),
      createdAt: json['createdAt']?.toString(),
      noteCount: int.tryParse(json['noteCount']?.toString() ?? '0'),
    );
  }
}
