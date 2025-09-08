import 'package:equatable/equatable.dart';
import 'package:notes_app/product/data/models/locale/token_model.dart';
import 'package:notes_app/product/data/models/remote/request/auth/user_login_request_model.dart';
import 'package:notes_app/product/data/models/remote/response/auth/user_token_response_model.dart';
import 'package:notes_app/product/data/repositories/locale/interfaces/app_locale_repository.dart';
import 'package:notes_app/product/data/repositories/remote/interfaces/auth_repository.dart';
import 'package:notes_app/product/state/base/base_cubit.dart';

part 'state/login_state.dart';

final class LoginViewModel extends BaseCubit<LoginState> {
  LoginViewModel(
    this._authRepository,
    this._appLocalRepository,
  ) : super(const LoginState());

  final AuthRepository _authRepository;
  final AppLocalRepository _appLocalRepository;

  Future<UserTokenResponseModel?> login(String email, String password) async {
    emit(state.copyWith(isLoading: true));
    final user = await _authRepository.login(
      UserLoginRequestModel(email: email, password: password),
    );

    final data = _appLocalRepository.readData();
    await _appLocalRepository.writeData(
      data.copyWith(
        tokenModel: TokenModel(
          refreshToken: user?.refreshToken,
          token: user?.token,
          username: user?.username,
        ),
      ),
    );
    emit(state.copyWith(isLoading: false));
    return user;
  }
}
