import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/models/post.dart';
import 'package:flutter_rule_example/domain/use_cases/get_posts_use_case.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_cubit.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// ViewModel Cubit managing paginated [Post] items.
@injectable
class PostsCubit extends PaginatedListCubit<Post> with LoggerMixin<PostsCubit> {
  new(this._getPostsUseCase);

  final GetPostsUseCase _getPostsUseCase;

  @override
  Logger get cubitLog => log;

  @override
  String get resourceName => 'posts';

  @override
  Future<Either<Failure, PaginatedPage<Post>>> fetchPage({
    required int page,
    required int limit,
  }) => _getPostsUseCase(page: page, limit: limit);
}
