import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/domain/models/user.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_state.dart';
import 'package:flutter_rule_example/ui/core/widgets/paginated_list_view.dart';
import 'package:flutter_rule_example/ui/features/users/view/users_view.dart';
import 'package:flutter_rule_example/ui/features/users/viewmodel/users_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _MockUsersCubit extends MockCubit<PaginatedListState<User>>
    implements UsersCubit;

void main() {
  late _MockUsersCubit cubit;

  setUp(() {
    cubit = _MockUsersCubit();
  });

  Widget buildSubject() {
    return TranslationProvider(
      child: MaterialApp(
        home: BlocProvider<UsersCubit>.value(
          value: cubit,
          child: const UsersView(),
        ),
      ),
    );
  }

  testWidgets('UsersView renders PaginatedListView with User items', (
    tester,
  ) async {
    const state = PaginatedListState<User>.loaded(
      items: [
        User(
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
        ),
      ],
      currentPage: 1,
      hasMore: false,
    );
    whenListen(cubit, Stream.value(state), initialState: state);

    await tester.pumpWidget(buildSubject());

    expect(find.byType(PaginatedListView<User>), findsOneWidget);
    expect(find.text(t.users.title), findsOneWidget);
    expect(find.text('Leanne Graham'), findsOneWidget);
  });
}
