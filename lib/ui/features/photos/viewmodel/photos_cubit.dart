import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/models/photo.dart';
import 'package:flutter_rule_example/domain/use_cases/get_photos_use_case.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_cubit.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// ViewModel Cubit managing paginated [Photo] items.
@injectable
class PhotosCubit extends PaginatedListCubit<Photo>
    with LoggerMixin<PhotosCubit> {
  new(this._getPhotosUseCase);

  final GetPhotosUseCase _getPhotosUseCase;

  @override
  Logger get cubitLog => log;

  @override
  String get resourceName => 'photos';

  @override
  Future<Either<Failure, PaginatedPage<Photo>>> fetchPage({
    required int page,
    required int limit,
  }) => _getPhotosUseCase(page: page, limit: limit);
}
