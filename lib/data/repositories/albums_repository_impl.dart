import 'package:dart_network_layer_dio/dart_network_layer_dio.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/data/mappers/network_result_mapper.dart';
import 'package:flutter_rule_example/data/network/commands/get_albums_command.dart';
import 'package:flutter_rule_example/domain/models/album.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/repositories/albums_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Concrete [AlbumsRepository] backed by [DioNetworkInvoker].
@LazySingleton(as: AlbumsRepository)
class AlbumsRepositoryImpl
    with LoggerMixin<AlbumsRepositoryImpl>
    implements AlbumsRepository {
  new(this._invoker);

  final DioNetworkInvoker _invoker;

  @override
  Future<Either<Failure, PaginatedPage<Album>>> getAlbums({
    required int page,
    required int limit,
  }) async {
    log.fine(() => 'Fetching albums page=$page limit=$limit');
    final result = await _invoker.send(
      GetAlbumsCommand(page: page, limit: limit),
    );
    return result.toEither((dto) {
      final items = dto.items.map((e) => e.toDomain()).toList(growable: false);
      log.info('Fetched ${items.length} albums for page $page');
      return PaginatedPage<Album>(
        items: items,
        page: page,
        hasMore: items.length >= limit,
      );
    })..fold(
      (failure) => log.warning('Failed to fetch albums: ${failure.message}'),
      (_) {},
    );
  }
}
