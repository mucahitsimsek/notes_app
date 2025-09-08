abstract interface class BaseUrlConfig {
  const BaseUrlConfig({
    required this.devUrl,
    required this.stageUrl,
    required this.prodUrl,
  });
  final String devUrl;
  final String stageUrl;
  final String prodUrl;

  String get url {
    return devUrl;
  }
}

final class ApiDataSourceUrl extends BaseUrlConfig {
  const ApiDataSourceUrl()
    : super(
        prodUrl: '',
        devUrl: 'https://bf1712708bc1.ngrok-free.app',
        stageUrl: '',
      );
}
