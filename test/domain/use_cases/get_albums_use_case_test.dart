import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/album.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/repositories/albums_repository.dart';
import 'package:flutter_rule_example/domain/use_cases/get_albums_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockAlbumsRepository extends Mock implements AlbumsRepository;

void main() {
  late _MockAlbumsRepository repository;
  late GetAlbumsUseCase useCase;

  setUp(() {
    repository = _MockAlbumsRepository();
    useCase = GetAlbumsUseCase(repository);
  });

  group('GetAlbumsUseCase', () {
    test('delegates page and limit to AlbumsRepository', () async {
      const page = PaginatedPage<Album>(
        items: [Album(id: 1, userId: 1, title: 'A')],
        page: 1,
        hasMore: true,
      );
      when(() => repository.getAlbums(page: 1, limit: 20))
          .thenAnswer((_) async => right(page));

      final result = await useCase(page: 1);

      expect(result, right<Failure, PaginatedPage<Album>>(page));
      verify(() => repository.getAlbums(page: 1, limit: 20)).called(1);
    });
  });
}
