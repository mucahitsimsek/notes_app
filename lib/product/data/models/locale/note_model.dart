import 'package:equatable/equatable.dart';

final class NoteLocaleModel extends Equatable {
  const NoteLocaleModel({
    this.id,
    this.title,
    this.content,
    this.categoryId,
    this.createdAt,
    this.updatedAt,
  });

  factory NoteLocaleModel.fromJson(Map<dynamic, dynamic> json) {
    return NoteLocaleModel(
      id: json['id']?.toString(),
      title: json['title']?.toString(),
      content: json['content']?.toString(),
      categoryId: json['category_id']?.toString(),
      createdAt: json['created_at']?.toString(),
      updatedAt: json['updated_at']?.toString(),
    );
  }

  final String? id;
  final String? title;
  final String? content;
  final String? categoryId;
  final String? createdAt;
  final String? updatedAt;

  NoteLocaleModel copyWith({
    String? id,
    String? title,
    String? content,
    String? categoryId,
    String? createdAt,
    String? updatedAt,
  }) {
    return NoteLocaleModel(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      categoryId: categoryId ?? this.categoryId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'category_id': categoryId,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  @override
  String toString() {
    return '''NoteLocaleModel(id: $id, title: $title, content: $content, category_id: $categoryId, created_at: $createdAt, updated_at: $updatedAt)''';
  }

  @override
  List<Object?> get props {
    return [
      id,
      title,
      content,
      categoryId,
      createdAt,
      updatedAt,
    ];
  }
}
