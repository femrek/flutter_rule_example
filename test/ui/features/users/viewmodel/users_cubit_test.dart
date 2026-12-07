import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/models/user.dart';
import 'package:flutter_rule_example/domain/use_cases/get_users_use_case.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_state.dart';
import 'package:flutter_rule_example/ui/features/users/viewmodel/users_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetUsersUseCase extends Mock implements GetUsersUseCase;

void main() {
  late _MockGetUsersUseCase getUsersUseCase;

  const user1 = User(
    id: 1,
    name: 'Leanne Graham',
    username: 'Bret',
    email: 'leanne@example.com',
    phone: '123',
    website: 'example.com',
    address: UserAddress(
      street: 'St',
      suite: '1',
      city: 'Gwenborough',
      zipcode: '00000',
      geo: UserGeo(lat: '0', lng: '0'),
    ),
    company: UserCompany(name: 'Romaguera', catchPhrase: 'CP', bs: 'BS'),
  );
  const failure = NetworkFailure('Offline');

  setUp(() {
    getUsersUseCase = _MockGetUsersUseCase();
  });

  group('UsersCubit', () {
    blocTest<UsersCubit, PaginatedListState<User>>(
      'emits [loading, loaded] on loadInitial success',
      setUp: () {
        when(() => getUsersUseCase(page: 1)).thenAnswer(
          (_) async => right(
            const PaginatedPage<User>(items: [user1], page: 1, hasMore: false),
          ),
        );
      },
      build: () => UsersCubit(getUsersUseCase),
      act: (cubit) => cubit.loadInitial(),
      expect: () => const [
        PaginatedListState<User>.loading(),
        PaginatedListState<User>.loaded(
          items: [user1],
          currentPage: 1,
          hasMore: false,
        ),
      ],
    );

    blocTest<UsersCubit, PaginatedListState<User>>(
      'emits [loading, failure] on loadInitial error',
      setUp: () {
        when(() => getUsersUseCase(page: 1))
            .thenAnswer((_) async => left(failure));
      },
      build: () => UsersCubit(getUsersUseCase),
      act: (cubit) => cubit.loadInitial(),
      expect: () => const [
        PaginatedListState<User>.loading(),
        PaginatedListState<User>.failure(failure),
      ],
    );
  });
}
