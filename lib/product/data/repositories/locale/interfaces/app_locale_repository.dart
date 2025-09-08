import 'package:notes_app/product/data/models/locale/app_locale_data_model.dart';

abstract interface class AppLocalRepository {
  Future<void> init();
  Future<void> writeData(AppLocalDataModel model);
  AppLocalDataModel readData();
}
