// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:notes_app/inject.dart' as _i357;
import 'package:notes_app/product/data/manager/app_locale_client_manager.dart'
    as _i33;
import 'package:notes_app/product/data/manager/notebook_locale_client_manager.dart'
    as _i414;
import 'package:notes_app/product/data/manager/product_network_manager.dart'
    as _i217;
import 'package:notes_app/product/data/repositories/locale/implements/app_locale_repository_impl.dart'
    as _i588;
import 'package:notes_app/product/data/repositories/locale/implements/notebook_repository_impl.dart'
    as _i952;
import 'package:notes_app/product/data/repositories/locale/interfaces/app_locale_repository.dart'
    as _i794;
import 'package:notes_app/product/data/repositories/locale/interfaces/notebook_repository.dart'
    as _i579;
import 'package:notes_app/product/data/repositories/remote/implements/auth_repository_impl.dart'
    as _i428;
import 'package:notes_app/product/data/repositories/remote/implements/notebook_remote_repository_impl.dart'
    as _i50;
import 'package:notes_app/product/data/repositories/remote/interfaces/auth_repository.dart'
    as _i74;
import 'package:notes_app/product/data/repositories/remote/interfaces/notebook_repository.dart'
    as _i787;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.singleton<_i217.ProductNetworkManager>(
      () => registerModule.productNetworkManager,
    );
    gh.lazySingleton<_i33.AppLocaleClientManager>(
      () => _i33.AppLocaleClientManager(),
    );
    gh.lazySingleton<_i414.NotebookLocaleClientManager>(
      () => _i414.NotebookLocaleClientManager(),
    );
    gh.factory<_i787.NotebookRemoteRepository>(
      () =>
          _i50.NotebookRemoteRepositoryImpl(gh<_i217.ProductNetworkManager>()),
    );
    gh.factory<_i74.AuthRepository>(
      () => _i428.AuthRepositoryImpl(gh<_i217.ProductNetworkManager>()),
    );
    gh.factory<_i579.NotebookRepository>(
      () =>
          _i952.NotebookRepositoryImpl(gh<_i414.NotebookLocaleClientManager>()),
    );
    gh.factory<_i794.AppLocalRepository>(
      () => _i588.AppLocalRepositoryImpl(gh<_i33.AppLocaleClientManager>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i357.RegisterModule {}
