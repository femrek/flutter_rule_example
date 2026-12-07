import 'package:auto_route/auto_route.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/routing/app_router.gr.dart';
import 'package:flutter_rule_example/ui/features/home/view/home_view.dart';
import 'package:flutter_rule_example/ui/features/home/viewmodel/home_cubit.dart';
import 'package:flutter_rule_example/ui/features/home/viewmodel/home_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockHomeCubit extends MockCubit<HomeState> implements HomeCubit;

class _MockStackRouter extends Mock implements StackRouter;

class _FakePageRouteInfo extends Fake implements PageRouteInfo;

void main() {
  late _MockHomeCubit homeCubit;
  late _MockStackRouter router;

  setUpAll(() {
    registerFallbackValue(_FakePageRouteInfo());
  });

  setUp(() {
    homeCubit = _MockHomeCubit();
    router = _MockStackRouter();
    when(() => router.push(any())).thenAnswer((_) async => null);
  });

  Widget buildSubject() {
    return TranslationProvider(
      child: MaterialApp(
        home: StackRouterScope(
          controller: router,
          stateHash: 0,
          child: BlocProvider<HomeCubit>.value(
            value: homeCubit,
            child: const HomeView(),
          ),
        ),
      ),
    );
  }

  group('HomeView', () {
    testWidgets('renders all 6 resource navigation buttons when loaded', (
      tester,
    ) async {
      whenListen(
        homeCubit,
        Stream<HomeState>.value(const HomeState.loaded()),
        initialState: const HomeState.loaded(),
      );

      await tester.pumpWidget(buildSubject());

      expect(find.text(t.home.title), findsOneWidget);
      expect(find.text(t.home.resources.posts), findsOneWidget);
      expect(find.text(t.home.resources.comments), findsOneWidget);
      expect(find.text(t.home.resources.albums), findsOneWidget);
      expect(find.text(t.home.resources.photos), findsOneWidget);
      expect(find.text(t.home.resources.todos), findsOneWidget);
      await tester.scrollUntilVisible(find.text(t.home.resources.users), 200);
      expect(find.text(t.home.resources.users), findsOneWidget);
    });

    testWidgets('navigates to PostsRoute when Posts button is tapped', (
      tester,
    ) async {
      whenListen(
        homeCubit,
        Stream<HomeState>.value(const HomeState.loaded()),
        initialState: const HomeState.loaded(),
      );

      await tester.pumpWidget(buildSubject());
      await tester.tap(find.text(t.home.resources.posts));

      verify(() => router.push(const PostsRoute())).called(1);
    });

    testWidgets('renders loading indicator when loading', (tester) async {
      whenListen(
        homeCubit,
        Stream<HomeState>.value(const HomeState.loading()),
        initialState: const HomeState.loading(),
      );

      await tester.pumpWidget(buildSubject());

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });
  });
}
