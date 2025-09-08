import 'package:flutter/material.dart';
import 'package:notes_app/product/utils/extensions/network_manager_extension.dart';
import 'package:vexana/vexana.dart';

abstract class BaseRepository with ChangeNotifier {
  BaseRepository(this.networkManager);
  final INetworkManager networkManager;

  /// Generic network call wrapper
  Future<R> request<T extends INetworkModel<T>, R>({
    required String path,
    required T parseModel,
    RequestType method = RequestType.GET,
    dynamic data,
  }) async {
    return networkManager.safeSend<T, R>(
      path: path,
      method: method,
      parseModel: parseModel,
      data: data,
    );
  }
}
