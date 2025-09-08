import 'package:equatable/equatable.dart';
import 'package:vexana/vexana.dart';

final class UpdateNoteRequestModel extends INetworkModel<UpdateNoteRequestModel>
    with EquatableMixin {
  const UpdateNoteRequestModel({
    this.title,
    this.content,
    this.categoryId,
  });

  final String? title;
  final String? content;
  final String? categoryId;

  UpdateNoteRequestModel copyWith({
    String? title,
    String? content,
    String? categoryId,
  }) {
    return UpdateNoteRequestModel(
      title: title ?? this.title,
      content: content ?? this.content,
      categoryId: categoryId ?? this.categoryId,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'content': content,
      'category_id': categoryId,
    };
  }

  @override
  String toString() =>
      '''UpdateNoteRequestModel(title: $title, content: $content, categoryId: $categoryId)''';

  @override
  List<Object?> get props => [title, content, categoryId];

  @override
  UpdateNoteRequestModel fromJson(Map<String, dynamic> json) {
    return UpdateNoteRequestModel(
      title: json['title']?.toString(),
      content: json['content']?.toString(),
      categoryId: json['category_id']?.toString(),
    );
  }
}
