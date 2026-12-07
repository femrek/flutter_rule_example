import 'package:flutter_rule_example/config/constants/pagination_constants.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/models/user.dart';
import 'package:flutter_rule_example/domain/repositories/users_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:remote_logging/remote_logging.dart';

/// Fetches a paginated page of [User] items.
@injectable
class GetUsersUseCase with LoggerMixin<GetUsersUseCase> {
  new(this._usersRepository);

  final UsersRepository _usersRepository;

  Future<Either<Failure, PaginatedPage<User>>> call({
    required int page,
    int limit = PaginationConstants.defaultPageSize,
  }) {
    log.fine(() => 'Executing GetUsersUseCase(page: $page, limit: $limit)');
    return _usersRepository.getUsers(page: page, limit: limit);
  }
}
