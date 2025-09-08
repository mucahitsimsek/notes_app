import 'package:notes_app/product/data/models/remote/request/auth/user_login_request_model.dart';
import 'package:notes_app/product/data/models/remote/request/auth/user_register_request_model.dart';
import 'package:notes_app/product/data/models/remote/response/auth/user_me_response_model.dart';
import 'package:notes_app/product/data/models/remote/response/auth/user_token_response_model.dart';

abstract interface class AuthRepository {
  Future<bool> isLoggedIn();
  Future<UserTokenResponseModel?> login(UserLoginRequestModel requestModel);
  Future<void> logOut();
  Future<UserTokenResponseModel?> signIn(UserRegisterRequestModel requestModel);
  Future<UserMeResponseModel?> getMe();
}
