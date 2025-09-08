import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:notes_app/inject.config.dart';
import 'package:notes_app/product/data/manager/product_network_manager.dart';

final GetIt getIt = GetIt.instance;

@InjectableInit()
void configureDependencies() {
  getIt.init();
}

@module
abstract class RegisterModule {
  @singleton
  ProductNetworkManager get productNetworkManager =>
      ProductNetworkManager.base();
}
