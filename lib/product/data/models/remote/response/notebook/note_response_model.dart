import 'package:equatable/equatable.dart';
import 'package:vexana/vexana.dart';

final class NoteResponseModel extends INetworkModel<NoteResponseModel>
    with EquatableMixin {
  const NoteResponseModel({
    this.id,
    this.title,
    this.content,
    this.categoryId,
    this.createdAt,
    this.updatedAt,
  });

  final String? id;
  final String? title;
  final String? content;
  final String? categoryId;
  final String? createdAt;
  final String? updatedAt;

  NoteResponseModel copyWith({
    String? id,
    String? title,
    String? content,
    String? categoryId,
    String? createdAt,
    String? updatedAt,
  }) {
    return NoteResponseModel(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      categoryId: categoryId ?? this.categoryId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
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
    return '''NoteResponseModel(id: $id, title: $title, content: $content, category_id: $categoryId, created_at: $createdAt, updated_at: $updatedAt)''';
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

  @override
  NoteResponseModel fromJson(Map<String, dynamic> json) {
    return NoteResponseModel(
      id: json['id']?.toString(),
      title: json['title']?.toString(),
      content: json['content']?.toString(),
      categoryId: json['category_id']?.toString(),
      createdAt: json['created_at']?.toString(),
      updatedAt: json['updated_at']?.toString(),
    );
  }
}
