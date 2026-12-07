import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/models/user.dart';
import 'package:flutter_rule_example/domain/use_cases/get_users_use_case.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_cubit.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// ViewModel Cubit managing paginated [User] items.
@injectable
class UsersCubit extends PaginatedListCubit<User> with LoggerMixin<UsersCubit> {
  new(this._getUsersUseCase);

  final GetUsersUseCase _getUsersUseCase;

  @override
  Logger get cubitLog => log;

  @override
  String get resourceName => 'users';

  @override
  Future<Either<Failure, PaginatedPage<User>>> fetchPage({
    required int page,
    required int limit,
  }) => _getUsersUseCase(page: page, limit: limit);
}
