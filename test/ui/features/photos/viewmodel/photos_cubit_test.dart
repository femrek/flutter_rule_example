import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/models/photo.dart';
import 'package:flutter_rule_example/domain/use_cases/get_photos_use_case.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_state.dart';
import 'package:flutter_rule_example/ui/features/photos/viewmodel/photos_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetPhotosUseCase extends Mock implements GetPhotosUseCase;

void main() {
  late _MockGetPhotosUseCase getPhotosUseCase;

  const photo1 = Photo(
    id: 1,
    albumId: 1,
    title: 'Photo 1',
    url: 'https://example.com/1',
    thumbnailUrl: 'https://example.com/1t',
  );
  const failure = NetworkFailure('Offline');

  setUp(() {
    getPhotosUseCase = _MockGetPhotosUseCase();
  });

  group('PhotosCubit', () {
    blocTest<PhotosCubit, PaginatedListState<Photo>>(
      'emits [loading, loaded] on loadInitial success',
      setUp: () {
        when(() => getPhotosUseCase(page: 1)).thenAnswer(
          (_) async => right(
            const PaginatedPage<Photo>(items: [photo1], page: 1, hasMore: true),
          ),
        );
      },
      build: () => PhotosCubit(getPhotosUseCase),
      act: (cubit) => cubit.loadInitial(),
      expect: () => const [
        PaginatedListState<Photo>.loading(),
        PaginatedListState<Photo>.loaded(
          items: [photo1],
          currentPage: 1,
          hasMore: true,
        ),
      ],
    );

    blocTest<PhotosCubit, PaginatedListState<Photo>>(
      'emits [loading, failure] on loadInitial error',
      setUp: () {
        when(() => getPhotosUseCase(page: 1))
            .thenAnswer((_) async => left(failure));
      },
      build: () => PhotosCubit(getPhotosUseCase),
      act: (cubit) => cubit.loadInitial(),
      expect: () => const [
        PaginatedListState<Photo>.loading(),
        PaginatedListState<Photo>.failure(failure),
      ],
    );
  });
}
