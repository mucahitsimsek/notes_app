import 'package:injectable/injectable.dart';
import 'package:notes_app/product/data/manager/hive_client.dart';
import 'package:notes_app/product/utils/constants/locale_key_constants.dart';

@lazySingleton
final class AppLocaleClientManager extends HiveClient<Map<dynamic, dynamic>> {
  AppLocaleClientManager() : super(LocaleKeyConstants.appLocale);
}
