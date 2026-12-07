import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/ui/features/home/view/home_view.dart';
import 'package:flutter_rule_example/ui/features/home/viewmodel/home_cubit.dart';
import 'package:flutter_rule_example/ui/features/home/viewmodel/home_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _MockHomeCubit extends MockCubit<HomeState> implements HomeCubit;

void main() {
  late _MockHomeCubit homeCubit;

  setUp(() {
    homeCubit = _MockHomeCubit();
  });

  Widget buildSubject() {
    return TranslationProvider(
      child: MaterialApp(
        home: BlocProvider<HomeCubit>.value(
          value: homeCubit,
          child: const HomeView(),
        ),
      ),
    );
  }

  group('HomeView', () {
    testWidgets('renders placeholder title and subtitle when loaded', (
      tester,
    ) async {
      whenListen(
        homeCubit,
        Stream<HomeState>.value(const HomeState.loaded()),
        initialState: const HomeState.loaded(),
      );

      await tester.pumpWidget(buildSubject());

      expect(find.text(t.home.title), findsOneWidget);
      expect(find.text(t.home.placeholderTitle), findsOneWidget);
      expect(find.text(t.home.placeholderSubtitle), findsOneWidget);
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
