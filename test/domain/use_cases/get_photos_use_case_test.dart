import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/models/photo.dart';
import 'package:flutter_rule_example/domain/repositories/photos_repository.dart';
import 'package:flutter_rule_example/domain/use_cases/get_photos_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockPhotosRepository extends Mock implements PhotosRepository;

void main() {
  late _MockPhotosRepository repository;
  late GetPhotosUseCase useCase;

  setUp(() {
    repository = _MockPhotosRepository();
    useCase = GetPhotosUseCase(repository);
  });

  group('GetPhotosUseCase', () {
    test('delegates page and limit to PhotosRepository', () async {
      const page = PaginatedPage<Photo>(
        items: [
          Photo(
            id: 1,
            albumId: 1,
            title: 'P',
            url: 'https://example.com/1',
            thumbnailUrl: 'https://example.com/1t',
          ),
        ],
        page: 1,
        hasMore: true,
      );
      when(() => repository.getPhotos(page: 1, limit: 20))
          .thenAnswer((_) async => right(page));

      final result = await useCase(page: 1);

      expect(result, right<Failure, PaginatedPage<Photo>>(page));
      verify(() => repository.getPhotos(page: 1, limit: 20)).called(1);
    });
  });
}
