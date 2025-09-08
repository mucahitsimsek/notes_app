// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [CategoryDetailView]
class CategoryDetailRoute extends PageRouteInfo<CategoryDetailRouteArgs> {
  CategoryDetailRoute({
    required LocaleCategoryModel category,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         CategoryDetailRoute.name,
         args: CategoryDetailRouteArgs(category: category, key: key),
         initialChildren: children,
       );

  static const String name = 'CategoryDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CategoryDetailRouteArgs>();
      return CategoryDetailView(category: args.category, key: args.key);
    },
  );
}

class CategoryDetailRouteArgs {
  const CategoryDetailRouteArgs({required this.category, this.key});

  final LocaleCategoryModel category;

  final Key? key;

  @override
  String toString() {
    return 'CategoryDetailRouteArgs{category: $category, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CategoryDetailRouteArgs) return false;
    return category == other.category && key == other.key;
  }

  @override
  int get hashCode => category.hashCode ^ key.hashCode;
}

/// generated route for
/// [CreateNoteView]
class CreateNoteRoute extends PageRouteInfo<CreateNoteRouteArgs> {
  CreateNoteRoute({
    Key? key,
    NoteLocaleModel? note,
    LocaleCategoryModel? category,
    List<PageRouteInfo>? children,
  }) : super(
         CreateNoteRoute.name,
         args: CreateNoteRouteArgs(key: key, note: note, category: category),
         initialChildren: children,
       );

  static const String name = 'CreateNoteRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CreateNoteRouteArgs>(
        orElse: () => const CreateNoteRouteArgs(),
      );
      return CreateNoteView(
        key: args.key,
        note: args.note,
        category: args.category,
      );
    },
  );
}

class CreateNoteRouteArgs {
  const CreateNoteRouteArgs({this.key, this.note, this.category});

  final Key? key;

  final NoteLocaleModel? note;

  final LocaleCategoryModel? category;

  @override
  String toString() {
    return 'CreateNoteRouteArgs{key: $key, note: $note, category: $category}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CreateNoteRouteArgs) return false;
    return key == other.key && note == other.note && category == other.category;
  }

  @override
  int get hashCode => key.hashCode ^ note.hashCode ^ category.hashCode;
}

/// generated route for
/// [HomeView]
class HomeRoute extends PageRouteInfo<void> {
  const HomeRoute({List<PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HomeView();
    },
  );
}

/// generated route for
/// [LoginView]
class LoginRoute extends PageRouteInfo<void> {
  const LoginRoute({List<PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LoginView();
    },
  );
}

/// generated route for
/// [OnboardingView]
class OnboardingRoute extends PageRouteInfo<void> {
  const OnboardingRoute({List<PageRouteInfo>? children})
    : super(OnboardingRoute.name, initialChildren: children);

  static const String name = 'OnboardingRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OnboardingView();
    },
  );
}

/// generated route for
/// [RegisterView]
class RegisterRoute extends PageRouteInfo<void> {
  const RegisterRoute({List<PageRouteInfo>? children})
    : super(RegisterRoute.name, initialChildren: children);

  static const String name = 'RegisterRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const RegisterView();
    },
  );
}

/// generated route for
/// [SplashView]
class SplashRoute extends PageRouteInfo<void> {
  const SplashRoute({List<PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SplashView();
    },
  );
}
