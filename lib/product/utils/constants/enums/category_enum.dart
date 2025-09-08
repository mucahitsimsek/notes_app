import 'package:easy_localization/easy_localization.dart';
import 'package:notes_app/product/init/language/locale_keys.g.dart';
import 'package:notes_app/product/utils/constants/asset_constants.dart';

enum CategoryEnum {
  work,
  others,
  personal,
  academic;

  const CategoryEnum();

  static CategoryEnum? fromCode(String? code) {
    switch (code?.toUpperCase()) {
      case 'WORK':
        return CategoryEnum.work;
      case 'OTHERS':
        return CategoryEnum.others;
      case 'PERSONAL':
        return CategoryEnum.personal;
      case 'ACADEMIC':
        return CategoryEnum.academic;
      default:
        return null;
    }
  }

  String get code {
    switch (this) {
      case CategoryEnum.work:
        return 'WORK';
      case CategoryEnum.others:
        return 'OTHERS';
      case CategoryEnum.personal:
        return 'PERSONAL';
      case CategoryEnum.academic:
        return 'ACADEMIC';
    }
  }

  String get icon {
    return switch (this) {
      work => AssetConstants.workSvg,
      others => AssetConstants.othersSvg,
      personal => AssetConstants.personalSvg,
      academic => AssetConstants.academicSvg,
    };
  }

  String get title {
    return switch (this) {
      work => LocaleKeys.category_work,
      others => LocaleKeys.category_others,
      personal => LocaleKeys.category_personal,
      academic => LocaleKeys.category_academic,
    }.tr();
  }
}
