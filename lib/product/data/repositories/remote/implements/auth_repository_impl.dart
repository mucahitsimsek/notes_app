import 'package:injectable/injectable.dart';
import 'package:notes_app/product/data/manager/product_network_manager.dart';
import 'package:notes_app/product/data/models/remote/request/auth/user_login_request_model.dart';
import 'package:notes_app/product/data/models/remote/request/auth/user_register_request_model.dart';
import 'package:notes_app/product/data/models/remote/response/auth/user_me_response_model.dart';
import 'package:notes_app/product/data/models/remote/response/auth/user_token_response_model.dart';
import 'package:notes_app/product/data/repositories/base/base_repository.dart';
import 'package:notes_app/product/data/repositories/remote/interfaces/auth_repository.dart';
import 'package:vexana/vexana.dart';

@Injectable(as: AuthRepository)
final class AuthRepositoryImpl extends BaseRepository
    implements AuthRepository {
  AuthRepositoryImpl(ProductNetworkManager super.networkManager);

  static const String _authBaseUrl = '/auth';
  static const String _loginUrl = '$_authBaseUrl/login';
  static const String _registerUrl = '$_authBaseUrl/signup';
  static const String _userMeUrl = '/users/me';
  static const String _logOutUrl = '$_authBaseUrl/logout';

  @override
  Future<bool> isLoggedIn() {
    throw UnimplementedError();
  }

  @override
  Future<void> logOut() {
    return request(
      path: _logOutUrl,
      parseModel: const EmptyModel(),
      method: RequestType.POST,
    );
  }

  @override
  Future<UserTokenResponseModel?> login(
    UserLoginRequestModel requestModel,
  ) async {
    return request<UserTokenResponseModel, UserTokenResponseModel>(
      path: _loginUrl,
      method: RequestType.POST,
      data: requestModel.toJson(),
      parseModel: const UserTokenResponseModel(),
    );
  }

  @override
  Future<UserTokenResponseModel> signIn(UserRegisterRequestModel requestModel) {
    return request<UserTokenResponseModel, UserTokenResponseModel>(
      path: _registerUrl,
      parseModel: const UserTokenResponseModel(),
      data: requestModel.toJson(),
      method: RequestType.POST,
    );
  }

  @override
  Future<UserMeResponseModel?> getMe() {
    return request<UserMeResponseModel, UserMeResponseModel>(
      path: _userMeUrl,
      parseModel: const UserMeResponseModel(),
    );
  }
}
