import 'package:fancy_dio_inspector/fancy_dio_inspector.dart';
import 'package:notes_app/product/data/models/remote/base_error_model.dart';
import 'package:notes_app/product/data/repositories/locale/interfaces/app_locale_repository.dart';
import 'package:notes_app/product/init/config/urls_config.dart';
import 'package:vexana/vexana.dart';

final class ProductNetworkManager extends NetworkManager<BaseErrorModel> {
  ProductNetworkManager.base()
    : super(
        options: BaseOptions(
          baseUrl: const ApiDataSourceUrl().url,
        ),
      );

  Future<void> init(AppLocalRepository appLocalRepository) async {
    addNetworkInterceptors(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final data = appLocalRepository.readData();
          final token = data.tokenModel.token;

          if (token != null && token.isNotEmpty) {
            options.headers.addAll({
              'Authorization': 'Bearer $token',
            });
          } else {
            options.headers.remove('Authorization');
          }

          handler.next(options);
        },
      ),
    );
    addNetworkInterceptors(
      FancyDioInterceptor(
        options: const FancyDioInspectorOptions(
          consoleOptions: FancyDioInspectorConsoleOptions(
            verbose: true,
          ),
        ),
      ),
    );
  }
}
