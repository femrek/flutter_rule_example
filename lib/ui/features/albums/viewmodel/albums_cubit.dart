import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/album.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/use_cases/get_albums_use_case.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_cubit.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// ViewModel Cubit managing paginated [Album] items.
@injectable
class AlbumsCubit extends PaginatedListCubit<Album>
    with LoggerMixin<AlbumsCubit> {
  new(this._getAlbumsUseCase);

  final GetAlbumsUseCase _getAlbumsUseCase;

  @override
  Logger get cubitLog => log;

  @override
  String get resourceName => 'albums';

  @override
  Future<Either<Failure, PaginatedPage<Album>>> fetchPage({
    required int page,
    required int limit,
  }) => _getAlbumsUseCase(page: page, limit: limit);
}
