import 'package:flutter_rule_example/config/constants/pagination_constants.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/comment.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/repositories/comments_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:remote_logging/remote_logging.dart';

/// Fetches a paginated page of [Comment] items.
@injectable
class GetCommentsUseCase with LoggerMixin<GetCommentsUseCase> {
  new(this._commentsRepository);

  final CommentsRepository _commentsRepository;

  Future<Either<Failure, PaginatedPage<Comment>>> call({
    required int page,
    int limit = PaginationConstants.defaultPageSize,
  }) {
    log.fine(() => 'Executing GetCommentsUseCase(page: $page, limit: $limit)');
    return _commentsRepository.getComments(page: page, limit: limit);
  }
}
