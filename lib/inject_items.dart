import 'package:notes_app/inject.dart';
import 'package:notes_app/product/data/manager/product_network_manager.dart';
import 'package:notes_app/product/data/repositories/locale/interfaces/app_locale_repository.dart';
import 'package:notes_app/product/data/repositories/locale/interfaces/notebook_repository.dart';

mixin InjectItems {
  static T _read<T extends Object>() => getIt<T>();

  static ProductNetworkManager get productNetworkManager =>
      _read<ProductNetworkManager>();
  static AppLocalRepository get appLocalRepository =>
      _read<AppLocalRepository>();
  static NotebookRepository get notebookRepository =>
      _read<NotebookRepository>();
}
