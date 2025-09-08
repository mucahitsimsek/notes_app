import 'package:notes_app/product/data/models/remote/request/notebook/create_note_request_model.dart';
import 'package:notes_app/product/data/models/remote/request/notebook/update_note_request_model.dart';
import 'package:notes_app/product/data/models/remote/response/notebook/category_response_model.dart';
import 'package:notes_app/product/data/models/remote/response/notebook/note_response_model.dart';

abstract interface class NotebookRemoteRepository {
  Future<List<CategoryResponseModel>?> getCategories();
  Future<CategoryResponseModel> getCategory(String categoryId);
  Future<List<NoteResponseModel>?> getNotes({String? categoryId});
  Future<NoteResponseModel> getNote(String noteId);
  Future<void> updateNote(UpdateNoteRequestModel updatedNote, String noteId);
  Future<NoteResponseModel> addNote(CreateNoteRequestModel note);
}
