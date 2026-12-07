import 'package:auto_route/auto_route.dart';
import 'package:flutter_rule_example/routing/app_router.gr.dart';
import 'package:flutter_rule_example/routing/guards/auth_guard.dart';
import 'package:injectable/injectable.dart';

/// Application root router configured with `auto_route`.
@singleton
@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  new(this.authGuard);

  /// Route guard available for protecting authenticated routes.
  final AuthGuard authGuard;

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: HomeRoute.page, initial: true),
    AutoRoute(page: LoginRoute.page),
    AutoRoute(page: PostsRoute.page),
    AutoRoute(page: CommentsRoute.page),
    AutoRoute(page: AlbumsRoute.page),
    AutoRoute(page: PhotosRoute.page),
    AutoRoute(page: TodosRoute.page),
    AutoRoute(page: UsersRoute.page),
  ];
}
