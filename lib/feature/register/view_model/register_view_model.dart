import 'package:equatable/equatable.dart';
import 'package:notes_app/product/data/models/locale/app_locale_data_model.dart';
import 'package:notes_app/product/data/models/locale/token_model.dart';
import 'package:notes_app/product/data/models/remote/request/auth/user_register_request_model.dart';
import 'package:notes_app/product/data/models/remote/response/auth/user_token_response_model.dart';
import 'package:notes_app/product/data/repositories/locale/interfaces/app_locale_repository.dart';
import 'package:notes_app/product/data/repositories/remote/interfaces/auth_repository.dart';
import 'package:notes_app/product/state/base/base_cubit.dart';

part 'state/register_state.dart';

final class RegisterViewModel extends BaseCubit<RegisterState> {
  RegisterViewModel(
    this._authService,
    this._appLocalRepository,
  ) : super(const RegisterState());

  final AuthRepository _authService;
  final AppLocalRepository _appLocalRepository;

  Future<UserTokenResponseModel?> register(
    UserRegisterRequestModel data,
  ) async {
    emit(state.copyWith(isLoading: true));
    final response = await _authService.signIn(data);
    final token = response?.token;
    final refreshToken = response?.refreshToken;
    if (response == null || token == null) return null;
    await _appLocalRepository.writeData(
      AppLocalDataModel(
        tokenModel: TokenModel(
          token: token,
          refreshToken: refreshToken,
        ),
      ),
    );
    emit(state.copyWith(isLoading: false));
    return response;
  }
}
