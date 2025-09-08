import 'package:equatable/equatable.dart';
import 'package:notes_app/inject.dart';
import 'package:notes_app/product/data/models/locale/app_locale_data_model.dart';
import 'package:notes_app/product/data/models/locale/category_model.dart';
import 'package:notes_app/product/data/models/locale/notebook_locale_data_model.dart';
import 'package:notes_app/product/data/models/remote/response/auth/user_me_response_model.dart';
import 'package:notes_app/product/data/models/remote/response/notebook/note_response_model.dart';
import 'package:notes_app/product/data/repositories/locale/interfaces/app_locale_repository.dart';
import 'package:notes_app/product/data/repositories/locale/interfaces/notebook_repository.dart';
import 'package:notes_app/product/data/repositories/remote/interfaces/auth_repository.dart';
import 'package:notes_app/product/data/repositories/remote/interfaces/notebook_repository.dart';
import 'package:notes_app/product/state/base/base_cubit.dart';
import 'package:notes_app/product/utils/mapper/converter.dart';
import 'package:notes_app/product/utils/mixins/flow_mixin.dart';

part 'state/home_state.dart';

final class HomeViewModel extends BaseCubit<HomeState> with FlowMixin {
  HomeViewModel() : super(const HomeState()) {
    _notebookRemoteRepository = getIt.call();
    _authRepository = getIt.call();
    _notebookRepository = getIt.call();
    _appLocalRepository = getIt.call();
    getCategories();
    _getUser();
  }

  late final NotebookRemoteRepository _notebookRemoteRepository;
  late final NotebookRepository _notebookRepository;
  late final AuthRepository _authRepository;
  late final AppLocalRepository _appLocalRepository;

  Future<void> getCategories() async {
    _changeLoadingStatus(true);
    final localeCategories = _notebookRepository.getCategories();
    emit(state.copyWith(categories: localeCategories));
    if (localeCategories?.isEmpty ?? true) {
      final categories = await _notebookRemoteRepository.getCategories();
      final notebook = _notebookRepository.getNotebook();
      final parsedCategories = categories?.map((e) => e.toLocale()).toList();
      await _notebookRepository.writeNotebook(
        notebook.copyWith(categories: parsedCategories),
      );
      emit(
        state.copyWith(
          categories: categories?.map((e) => e.toLocale()).toList(),
        ),
      );
    }

    _changeLoadingStatus(false);
  }

  Future<void> getNotes(String categoryId) async {
    _changeLoadingStatus(true);
    final notes = await _notebookRemoteRepository.getNotes(
      categoryId: categoryId,
    );
    emit(state.copyWith(notes: notes));
    _changeLoadingStatus(false);
  }

  void _changeLoadingStatus([bool? value]) {
    emit(state.copyWith(isLoading: value ?? !state.isLoading));
  }

  Future<void> _getUser() async {
    _changeLoadingStatus(true);
    final username = _appLocalRepository.readData().tokenModel.username;
    emit(state.copyWith(user: UserMeResponseModel(username: username)));
    if (username == null) {
      await flow(() async {
        final user = await _authRepository.getMe();
        await _appLocalRepository.writeData(
          _appLocalRepository.readData().copyWith(
            tokenModel: _appLocalRepository.readData().tokenModel.copyWith(
              username: user?.username,
            ),
          ),
        );
        emit(state.copyWith(user: user));
      });
    }
    _changeLoadingStatus(false);
  }

  Future<void> logOut() async {
    await _appLocalRepository.writeData(const AppLocalDataModel());
    await _notebookRepository.writeNotebook(const NotebookLocaleDataModel());
    await _authRepository.logOut();
  }
}
