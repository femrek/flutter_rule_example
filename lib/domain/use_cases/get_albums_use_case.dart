import 'package:flutter_rule_example/config/constants/pagination_constants.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/album.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/repositories/albums_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:remote_logging/remote_logging.dart';

/// Fetches a paginated page of [Album] items.
@injectable
class GetAlbumsUseCase with LoggerMixin<GetAlbumsUseCase> {
  new(this._albumsRepository);

  final AlbumsRepository _albumsRepository;

  Future<Either<Failure, PaginatedPage<Album>>> call({
    required int page,
    int limit = PaginationConstants.defaultPageSize,
  }) {
    log.fine(() => 'Executing GetAlbumsUseCase(page: $page, limit: $limit)');
    return _albumsRepository.getAlbums(page: page, limit: limit);
  }
}
