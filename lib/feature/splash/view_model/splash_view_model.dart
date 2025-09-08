import 'package:notes_app/feature/splash/view_model/state/splash_state.dart';
import 'package:notes_app/product/data/models/locale/app_locale_data_model.dart';
import 'package:notes_app/product/data/models/locale/token_model.dart';
import 'package:notes_app/product/data/repositories/locale/interfaces/app_locale_repository.dart';
import 'package:notes_app/product/data/repositories/remote/interfaces/auth_repository.dart';
import 'package:notes_app/product/state/base/base_cubit.dart';

class SplashViewModel extends BaseCubit<SplashState> {
  SplashViewModel(
    this._appLocalRepository,
    this._authRepository,
  ) : super(SplashState());

  late final AppLocalRepository _appLocalRepository;
  late final AuthRepository _authRepository;

  TokenModel? get token => _appLocalRepository.readData().tokenModel;

  void clearLocale() =>
      _appLocalRepository.writeData(const AppLocalDataModel());

  Future<bool> isLoggedIn() async {
    final user = await _authRepository.getMe();
    if (user == null || user.uid == null) return false;
    return true;
  }
}
