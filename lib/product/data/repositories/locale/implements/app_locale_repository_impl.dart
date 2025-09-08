import 'package:injectable/injectable.dart';
import 'package:notes_app/product/data/manager/app_locale_client_manager.dart';
import 'package:notes_app/product/data/models/locale/app_locale_data_model.dart';
import 'package:notes_app/product/data/repositories/locale/interfaces/app_locale_repository.dart';
import 'package:notes_app/product/utils/constants/locale_key_constants.dart';

@Injectable(as: AppLocalRepository)
final class AppLocalRepositoryImpl implements AppLocalRepository {
  AppLocalRepositoryImpl(this._hiveClient);
  final AppLocaleClientManager _hiveClient;
  final String _key = LocaleKeyConstants.appLocale;

  @override
  Future<void> init() {
    return _hiveClient.init();
  }

  @override
  Future<void> writeData(AppLocalDataModel model) {
    return _hiveClient.write(_key, model.toJson());
  }

  @override
  AppLocalDataModel readData() {
    final data = _hiveClient.read(_key);
    if (data == null) {
      return const AppLocalDataModel();
    }
    return AppLocalDataModel.fromJson(data.cast());
  }
}
