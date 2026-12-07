import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/models/user.dart';
import 'package:flutter_rule_example/domain/repositories/users_repository.dart';
import 'package:flutter_rule_example/domain/use_cases/get_users_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockUsersRepository extends Mock implements UsersRepository;

void main() {
  late _MockUsersRepository repository;
  late GetUsersUseCase useCase;

  setUp(() {
    repository = _MockUsersRepository();
    useCase = GetUsersUseCase(repository);
  });

  group('GetUsersUseCase', () {
    test('delegates page and limit to UsersRepository', () async {
      const page = PaginatedPage<User>(
        items: [
          User(
            id: 1,
            name: 'Leanne',
            username: 'Bret',
            email: 'a@b.com',
            phone: '123',
            website: 'example.com',
            address: UserAddress(
              street: 'St',
              suite: '1',
              city: 'City',
              zipcode: '00000',
              geo: UserGeo(lat: '0', lng: '0'),
            ),
            company: UserCompany(name: 'Co', catchPhrase: 'CP', bs: 'BS'),
          ),
        ],
        page: 1,
        hasMore: false,
      );
      when(() => repository.getUsers(page: 1, limit: 20))
          .thenAnswer((_) async => right(page));

      final result = await useCase(page: 1);

      expect(result, right<Failure, PaginatedPage<User>>(page));
      verify(() => repository.getUsers(page: 1, limit: 20)).called(1);
    });
  });
}
