import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/comment.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/use_cases/get_comments_use_case.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_cubit.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// ViewModel Cubit managing paginated [Comment] items.
@injectable
class CommentsCubit extends PaginatedListCubit<Comment>
    with LoggerMixin<CommentsCubit> {
  new(this._getCommentsUseCase);

  final GetCommentsUseCase _getCommentsUseCase;

  @override
  Logger get cubitLog => log;

  @override
  String get resourceName => 'comments';

  @override
  Future<Either<Failure, PaginatedPage<Comment>>> fetchPage({
    required int page,
    required int limit,
  }) => _getCommentsUseCase(page: page, limit: limit);
}
