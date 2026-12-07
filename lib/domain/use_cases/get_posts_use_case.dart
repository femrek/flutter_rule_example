import 'package:flutter_rule_example/config/constants/pagination_constants.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/models/post.dart';
import 'package:flutter_rule_example/domain/repositories/posts_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:remote_logging/remote_logging.dart';

/// Fetches a paginated page of [Post] items.
@injectable
class GetPostsUseCase with LoggerMixin<GetPostsUseCase> {
  new(this._postsRepository);

  final PostsRepository _postsRepository;

  Future<Either<Failure, PaginatedPage<Post>>> call({
    required int page,
    int limit = PaginationConstants.defaultPageSize,
  }) {
    log.fine(() => 'Executing GetPostsUseCase(page: $page, limit: $limit)');
    return _postsRepository.getPosts(page: page, limit: limit);
  }
}
