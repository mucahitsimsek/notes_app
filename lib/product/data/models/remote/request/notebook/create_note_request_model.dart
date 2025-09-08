import 'package:equatable/equatable.dart';
import 'package:vexana/vexana.dart';

final class CreateNoteRequestModel extends INetworkModel<CreateNoteRequestModel>
    with EquatableMixin {
  const CreateNoteRequestModel({
    required this.title,
    required this.content,
    required this.categoryId,
  });

  final String title;
  final String content;
  final String categoryId;

  CreateNoteRequestModel copyWith({
    String? title,
    String? content,
    String? categoryId,
  }) {
    return CreateNoteRequestModel(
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
      '''CreateNoteRequestModel(title: $title, content: $content, categoryId: $categoryId)''';

  @override
  List<Object> get props => [title, content, categoryId];

  @override
  CreateNoteRequestModel fromJson(Map<String, dynamic> json) {
    return CreateNoteRequestModel(
      title: json['title'].toString(),
      content: json['content'].toString(),
      categoryId: json['category_id'].toString(),
    );
  }
}
