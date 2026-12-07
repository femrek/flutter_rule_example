// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dart_network_layer_dio/dart_network_layer_dio.dart' as _i58;
import 'package:dio/dio.dart' as _i361;
import 'package:flutter_rule_example/config/env/app_env.dart' as _i686;
import 'package:flutter_rule_example/config/env/dev_env.dart' as _i578;
import 'package:flutter_rule_example/config/env/prod_env.dart' as _i752;
import 'package:flutter_rule_example/data/network/dtos/jwt_token.dart' as _i715;
import 'package:flutter_rule_example/data/network/invoker/logger_network_invoker.dart'
    as _i776;
import 'package:flutter_rule_example/data/repositories/albums_repository_impl.dart'
    as _i170;
import 'package:flutter_rule_example/data/repositories/auth_repository_impl.dart'
    as _i279;
import 'package:flutter_rule_example/data/repositories/comments_repository_impl.dart'
    as _i871;
import 'package:flutter_rule_example/data/repositories/logging_repository_impl.dart'
    as _i1015;
import 'package:flutter_rule_example/data/repositories/photos_repository_impl.dart'
    as _i1000;
import 'package:flutter_rule_example/data/repositories/posts_repository_impl.dart'
    as _i448;
import 'package:flutter_rule_example/data/repositories/secure_token_storage.dart'
    as _i401;
import 'package:flutter_rule_example/data/repositories/session_refresher.dart'
    as _i1039;
import 'package:flutter_rule_example/data/repositories/settings_repository_impl.dart'
    as _i411;
import 'package:flutter_rule_example/data/repositories/todos_repository_impl.dart'
    as _i34;
import 'package:flutter_rule_example/data/repositories/users_repository_impl.dart'
    as _i400;
import 'package:flutter_rule_example/di/modules/auth_module.dart' as _i487;
import 'package:flutter_rule_example/di/modules/network_module.dart' as _i737;
import 'package:flutter_rule_example/di/modules/storage_module.dart' as _i166;
import 'package:flutter_rule_example/domain/repositories/albums_repository.dart'
    as _i316;
import 'package:flutter_rule_example/domain/repositories/auth_repository.dart'
    as _i918;
import 'package:flutter_rule_example/domain/repositories/comments_repository.dart'
    as _i304;
import 'package:flutter_rule_example/domain/repositories/logging_repository.dart'
    as _i1057;
import 'package:flutter_rule_example/domain/repositories/photos_repository.dart'
    as _i916;
import 'package:flutter_rule_example/domain/repositories/posts_repository.dart'
    as _i955;
import 'package:flutter_rule_example/domain/repositories/settings_repository.dart'
    as _i1001;
import 'package:flutter_rule_example/domain/repositories/todos_repository.dart'
    as _i219;
import 'package:flutter_rule_example/domain/repositories/users_repository.dart'
    as _i187;
import 'package:flutter_rule_example/domain/use_cases/auth/check_auth_session_status_use_case.dart'
    as _i282;
import 'package:flutter_rule_example/domain/use_cases/auth/check_local_auth_status_use_case.dart'
    as _i851;
import 'package:flutter_rule_example/domain/use_cases/auth/login_use_case.dart'
    as _i680;
import 'package:flutter_rule_example/domain/use_cases/auth/logout_use_case.dart'
    as _i120;
import 'package:flutter_rule_example/domain/use_cases/auth/watch_auth_state_use_case.dart'
    as _i297;
import 'package:flutter_rule_example/domain/use_cases/get_albums_use_case.dart'
    as _i105;
import 'package:flutter_rule_example/domain/use_cases/get_comments_use_case.dart'
    as _i883;
import 'package:flutter_rule_example/domain/use_cases/get_photos_use_case.dart'
    as _i468;
import 'package:flutter_rule_example/domain/use_cases/get_posts_use_case.dart'
    as _i667;
import 'package:flutter_rule_example/domain/use_cases/get_todos_use_case.dart'
    as _i376;
import 'package:flutter_rule_example/domain/use_cases/get_users_use_case.dart'
    as _i1009;
import 'package:flutter_rule_example/routing/app_router.dart' as _i1038;
import 'package:flutter_rule_example/routing/guards/auth_guard.dart' as _i311;
import 'package:flutter_rule_example/ui/core/bloc/login/login_cubit.dart'
    as _i280;
import 'package:flutter_rule_example/ui/features/albums/viewmodel/albums_cubit.dart'
    as _i682;
import 'package:flutter_rule_example/ui/features/comments/viewmodel/comments_cubit.dart'
    as _i622;
import 'package:flutter_rule_example/ui/features/home/viewmodel/home_cubit.dart'
    as _i440;
import 'package:flutter_rule_example/ui/features/photos/viewmodel/photos_cubit.dart'
    as _i628;
import 'package:flutter_rule_example/ui/features/posts/viewmodel/posts_cubit.dart'
    as _i281;
import 'package:flutter_rule_example/ui/features/todos/viewmodel/todos_cubit.dart'
    as _i283;
import 'package:flutter_rule_example/ui/features/users/viewmodel/users_cubit.dart'
    as _i233;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:fresh_dio/fresh_dio.dart' as _i856;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

const String _dev = 'dev';
const String _prod = 'prod';

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final storageModule = _$StorageModule();
    final authModule = _$AuthModule();
    final networkModule = _$NetworkModule();
    gh.factory<_i440.HomeCubit>(() => _i440.HomeCubit());
    await gh.singletonAsync<_i460.SharedPreferences>(
      () => storageModule.sharedPreferences,
      preResolve: true,
    );
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => authModule.flutterSecureStorage,
    );
    gh.singleton<_i686.AppEnv>(() => _i578.DevEnv(), registerFor: {_dev});
    gh.lazySingleton<_i1001.SettingsRepository>(
      () => _i411.SettingsRepositoryImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i401.SecureTokenStorage>(
      () => _i401.SecureTokenStorage(gh<_i558.FlutterSecureStorage>()),
    );
    gh.singleton<_i686.AppEnv>(() => _i752.ProdEnv(), registerFor: {_prod});
    gh.singleton<_i776.LoggerNetworkInvoker>(
      () => _i776.LoggerNetworkInvoker(gh<_i686.AppEnv>()),
    );
    gh.lazySingleton<_i1039.SessionRefresher>(
      () => _i1039.SessionRefresher(
        gh<_i686.AppEnv>(),
        gh<_i401.SecureTokenStorage>(),
      ),
    );
    await gh.singletonAsync<_i1057.LoggingRepository>(
      () => _i1015.LoggingRepositoryImpl.create(
        gh<_i776.LoggerNetworkInvoker>(),
        gh<_i686.AppEnv>(),
        gh<_i1001.SettingsRepository>(),
      ),
      preResolve: true,
    );
    gh.lazySingleton<_i856.Fresh<_i715.JwtToken>>(
      () => networkModule.fresh(
        gh<_i401.SecureTokenStorage>(),
        gh<_i1039.SessionRefresher>(),
      ),
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.dio(
        gh<_i686.AppEnv>(),
        gh<_i856.Fresh<_i715.JwtToken>>(),
      ),
    );
    gh.lazySingleton<_i58.DioNetworkInvoker>(
      () => networkModule.invoker(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i304.CommentsRepository>(
      () => _i871.CommentsRepositoryImpl(gh<_i58.DioNetworkInvoker>()),
    );
    gh.lazySingleton<_i187.UsersRepository>(
      () => _i400.UsersRepositoryImpl(gh<_i58.DioNetworkInvoker>()),
    );
    gh.lazySingleton<_i916.PhotosRepository>(
      () => _i1000.PhotosRepositoryImpl(gh<_i58.DioNetworkInvoker>()),
    );
    gh.lazySingleton<_i955.PostsRepository>(
      () => _i448.PostsRepositoryImpl(gh<_i58.DioNetworkInvoker>()),
    );
    gh.lazySingleton<_i316.AlbumsRepository>(
      () => _i170.AlbumsRepositoryImpl(gh<_i58.DioNetworkInvoker>()),
    );
    gh.factory<_i105.GetAlbumsUseCase>(
      () => _i105.GetAlbumsUseCase(gh<_i316.AlbumsRepository>()),
    );
    gh.factory<_i1009.GetUsersUseCase>(
      () => _i1009.GetUsersUseCase(gh<_i187.UsersRepository>()),
    );
    gh.factory<_i667.GetPostsUseCase>(
      () => _i667.GetPostsUseCase(gh<_i955.PostsRepository>()),
    );
    gh.lazySingleton<_i918.AuthRepository>(
      () => _i279.AuthRepositoryImpl(
        gh<_i58.DioNetworkInvoker>(),
        gh<_i856.Fresh<_i715.JwtToken>>(),
        gh<_i401.SecureTokenStorage>(),
        gh<_i1039.SessionRefresher>(),
      ),
    );
    gh.factory<_i468.GetPhotosUseCase>(
      () => _i468.GetPhotosUseCase(gh<_i916.PhotosRepository>()),
    );
    gh.factory<_i282.CheckAuthSessionStatusUseCase>(
      () => _i282.CheckAuthSessionStatusUseCase(gh<_i918.AuthRepository>()),
    );
    gh.factory<_i851.CheckLocalAuthStatusUseCase>(
      () => _i851.CheckLocalAuthStatusUseCase(gh<_i918.AuthRepository>()),
    );
    gh.factory<_i680.LoginUseCase>(
      () => _i680.LoginUseCase(gh<_i918.AuthRepository>()),
    );
    gh.factory<_i120.LogoutUseCase>(
      () => _i120.LogoutUseCase(gh<_i918.AuthRepository>()),
    );
    gh.factory<_i297.WatchAuthStateUseCase>(
      () => _i297.WatchAuthStateUseCase(gh<_i918.AuthRepository>()),
    );
    gh.lazySingleton<_i280.LoginCubit>(
      () => _i280.LoginCubit(
        gh<_i282.CheckAuthSessionStatusUseCase>(),
        gh<_i680.LoginUseCase>(),
        gh<_i120.LogoutUseCase>(),
        gh<_i297.WatchAuthStateUseCase>(),
      ),
    );
    gh.lazySingleton<_i219.TodosRepository>(
      () => _i34.TodosRepositoryImpl(gh<_i58.DioNetworkInvoker>()),
    );
    gh.factory<_i233.UsersCubit>(
      () => _i233.UsersCubit(gh<_i1009.GetUsersUseCase>()),
    );
    gh.factory<_i883.GetCommentsUseCase>(
      () => _i883.GetCommentsUseCase(gh<_i304.CommentsRepository>()),
    );
    gh.factory<_i682.AlbumsCubit>(
      () => _i682.AlbumsCubit(gh<_i105.GetAlbumsUseCase>()),
    );
    gh.singleton<_i311.AuthGuard>(
      () => _i311.AuthGuard(gh<_i851.CheckLocalAuthStatusUseCase>()),
    );
    gh.singleton<_i1038.AppRouter>(
      () => _i1038.AppRouter(gh<_i311.AuthGuard>()),
    );
    gh.factory<_i281.PostsCubit>(
      () => _i281.PostsCubit(gh<_i667.GetPostsUseCase>()),
    );
    gh.factory<_i628.PhotosCubit>(
      () => _i628.PhotosCubit(gh<_i468.GetPhotosUseCase>()),
    );
    gh.factory<_i376.GetTodosUseCase>(
      () => _i376.GetTodosUseCase(gh<_i219.TodosRepository>()),
    );
    gh.factory<_i622.CommentsCubit>(
      () => _i622.CommentsCubit(gh<_i883.GetCommentsUseCase>()),
    );
    gh.factory<_i283.TodosCubit>(
      () => _i283.TodosCubit(gh<_i376.GetTodosUseCase>()),
    );
    return this;
  }
}

class _$StorageModule extends _i166.StorageModule {}

class _$AuthModule extends _i487.AuthModule {}

class _$NetworkModule extends _i737.NetworkModule {}
