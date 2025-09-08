import 'dart:developer';

import 'package:notes_app/product/data/models/remote/base_error_model.dart';
import 'package:notes_app/product/utils/extensions/custom_exceptions.dart';
import 'package:vexana/vexana.dart';

extension NetworkManagerExtensions on INetworkManager {
  Future<R> safeSend<T extends INetworkModel<T>, R>({
    required String path,
    required RequestType method,
    required T parseModel,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    final response = await send<T, R>(
      path,
      method: method,
      parseModel: parseModel,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );

    final error = response.error;

    if (error is BaseErrorModel) {
      log((error! as BaseErrorModel).detail.toString());
    }

    if (response.data != null) {
      return response.data! as R;
    }

    if (response.error?.statusCode == 401 ||
        response.error?.statusCode == 403) {
      throw UnAuthenticatedException();
    }

    throw NoInternetConnection();
  }
}
