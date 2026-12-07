import 'package:flutter_rule_example/di/injection.config.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

/// Global service locator instance configured by `injectable`.
final GetIt getIt = GetIt.instance;

/// Initializes all registered dependencies for the active [environment].
@InjectableInit()
Future<void> configureDependencies({String environment = Environment.dev}) =>
    getIt.init(environment: environment);
