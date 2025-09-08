import 'package:injectable/injectable.dart';
import 'package:notes_app/product/data/manager/product_network_manager.dart';
import 'package:notes_app/product/data/models/remote/request/notebook/create_note_request_model.dart';
import 'package:notes_app/product/data/models/remote/request/notebook/update_note_request_model.dart';
import 'package:notes_app/product/data/models/remote/response/notebook/category_response_model.dart';
import 'package:notes_app/product/data/models/remote/response/notebook/note_response_model.dart';
import 'package:notes_app/product/data/repositories/base/base_repository.dart';
import 'package:notes_app/product/data/repositories/remote/interfaces/notebook_repository.dart';
import 'package:vexana/vexana.dart';

@Injectable(as: NotebookRemoteRepository)
final class NotebookRemoteRepositoryImpl extends BaseRepository
    implements NotebookRemoteRepository {
  NotebookRemoteRepositoryImpl(ProductNetworkManager super.networkManager);

  static const String _notesUrl = '/notes';
  static const String _categoriesUrl = '/category';

  @override
  Future<NoteResponseModel> addNote(CreateNoteRequestModel note) {
    return request<NoteResponseModel, NoteResponseModel>(
      path: _notesUrl,
      parseModel: const NoteResponseModel(),
      data: note.toJson(),
      method: RequestType.POST,
    );
  }

  @override
  Future<NoteResponseModel> getNote(String noteId) async {
    return request<NoteResponseModel, NoteResponseModel>(
      path: '$_notesUrl/$noteId',
      parseModel: const NoteResponseModel(),
    );
  }

  @override
  Future<List<NoteResponseModel>> getNotes({String? categoryId}) async {
    return request<NoteResponseModel, List<NoteResponseModel>>(
      path: '$_notesUrl?category_id=$categoryId',
      parseModel: const NoteResponseModel(),
    );
  }

  @override
  Future<void> updateNote(
    UpdateNoteRequestModel updatedNote,
    String noteId,
  ) {
    return request<EmptyModel, void>(
      path: '$_notesUrl/$noteId',
      parseModel: const EmptyModel(),
      method: RequestType.PUT,
      data: updatedNote.toJson(),
    );
  }

  @override
  Future<List<CategoryResponseModel>> getCategories() {
    return request<CategoryResponseModel, List<CategoryResponseModel>>(
      path: '$_categoriesUrl/all',
      parseModel: const CategoryResponseModel(),
    );
  }

  @override
  Future<CategoryResponseModel> getCategory(String categoryId) async {
    return request<CategoryResponseModel, CategoryResponseModel>(
      path: '$_categoriesUrl/$categoryId',
      parseModel: const CategoryResponseModel(),
    );
  }
}
