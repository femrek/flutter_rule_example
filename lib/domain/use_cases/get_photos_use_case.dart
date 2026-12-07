import 'package:flutter_rule_example/config/constants/pagination_constants.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/models/photo.dart';
import 'package:flutter_rule_example/domain/repositories/photos_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:remote_logging/remote_logging.dart';

/// Fetches a paginated page of [Photo] items.
@injectable
class GetPhotosUseCase with LoggerMixin<GetPhotosUseCase> {
  new(this._photosRepository);

  final PhotosRepository _photosRepository;

  Future<Either<Failure, PaginatedPage<Photo>>> call({
    required int page,
    int limit = PaginationConstants.defaultPageSize,
  }) {
    log.fine(() => 'Executing GetPhotosUseCase(page: $page, limit: $limit)');
    return _photosRepository.getPhotos(page: page, limit: limit);
  }
}
