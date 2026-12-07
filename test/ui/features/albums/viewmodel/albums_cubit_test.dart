import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/album.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/use_cases/get_albums_use_case.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_state.dart';
import 'package:flutter_rule_example/ui/features/albums/viewmodel/albums_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetAlbumsUseCase extends Mock implements GetAlbumsUseCase;

void main() {
  late _MockGetAlbumsUseCase getAlbumsUseCase;

  const album1 = Album(id: 1, userId: 1, title: 'Album 1');
  const failure = NetworkFailure('Offline');

  setUp(() {
    getAlbumsUseCase = _MockGetAlbumsUseCase();
  });

  group('AlbumsCubit', () {
    blocTest<AlbumsCubit, PaginatedListState<Album>>(
      'emits [loading, loaded] on loadInitial success',
      setUp: () {
        when(() => getAlbumsUseCase(page: 1)).thenAnswer(
          (_) async => right(
            const PaginatedPage<Album>(items: [album1], page: 1, hasMore: true),
          ),
        );
      },
      build: () => AlbumsCubit(getAlbumsUseCase),
      act: (cubit) => cubit.loadInitial(),
      expect: () => const [
        PaginatedListState<Album>.loading(),
        PaginatedListState<Album>.loaded(
          items: [album1],
          currentPage: 1,
          hasMore: true,
        ),
      ],
    );

    blocTest<AlbumsCubit, PaginatedListState<Album>>(
      'emits [loading, failure] on loadInitial error',
      setUp: () {
        when(() => getAlbumsUseCase(page: 1))
            .thenAnswer((_) async => left(failure));
      },
      build: () => AlbumsCubit(getAlbumsUseCase),
      act: (cubit) => cubit.loadInitial(),
      expect: () => const [
        PaginatedListState<Album>.loading(),
        PaginatedListState<Album>.failure(failure),
      ],
    );
  });
}
