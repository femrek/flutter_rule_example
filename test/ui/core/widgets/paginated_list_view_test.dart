import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_state.dart';
import 'package:flutter_rule_example/ui/core/widgets/paginated_list_view.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget buildSubject({
    required PaginatedListState<String> state,
    VoidCallback? onLoadMore,
    Future<void> Function()? onRefresh,
    VoidCallback? onRetry,
  }) {
    return TranslationProvider(
      child: MaterialApp(
        home: Scaffold(
          body: PaginatedListView<String>(
            state: state,
            onLoadMore: onLoadMore ?? () {},
            onRefresh: onRefresh ?? () async {},
            onRetry: onRetry ?? () {},
            itemBuilder: (_, item) => SizedBox(height: 80, child: Text(item)),
          ),
        ),
      ),
    );
  }

  group('PaginatedListView', () {
    testWidgets('shows loading indicator on initial/loading state', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildSubject(state: const PaginatedListState<String>.loading()),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('shows error message and invokes onRetry when tapped', (
      tester,
    ) async {
      var retried = false;
      await tester.pumpWidget(
        buildSubject(
          state: const PaginatedListState<String>.failure(
            NetworkFailure('Offline'),
          ),
          onRetry: () => retried = true,
        ),
      );

      expect(find.text(t.errors.network), findsOneWidget);
      await tester.tap(find.text(t.pagination.retry));
      expect(retried, isTrue);
    });

    testWidgets('shows empty message when loaded list is empty', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildSubject(
          state: const PaginatedListState<String>.loaded(
            items: [],
            currentPage: 1,
            hasMore: false,
          ),
        ),
      );

      expect(find.text(t.pagination.emptyList), findsOneWidget);
    });

    testWidgets('triggers onLoadMore when scrolled near bottom', (
      tester,
    ) async {
      var loadMoreCalls = 0;
      final items = List<String>.generate(20, (i) => 'Item $i');
      await tester.pumpWidget(
        buildSubject(
          state: PaginatedListState<String>.loaded(
            items: items,
            currentPage: 1,
            hasMore: true,
          ),
          onLoadMore: () => loadMoreCalls++,
        ),
      );

      await tester.drag(find.byType(ListView), const Offset(0, -1500));
      await tester.pump();

      expect(loadMoreCalls, greaterThanOrEqualTo(1));
    });

    testWidgets('shows footer retry when loadMoreFailure is present', (
      tester,
    ) async {
      var loadMoreCalls = 0;
      await tester.pumpWidget(
        buildSubject(
          state: const PaginatedListState<String>.loaded(
            items: ['Item 1'],
            currentPage: 1,
            hasMore: true,
            loadMoreFailure: NetworkFailure('Offline'),
          ),
          onLoadMore: () => loadMoreCalls++,
        ),
      );

      expect(find.text(t.pagination.loadMoreError), findsOneWidget);
      await tester.tap(find.text(t.pagination.retry));
      expect(loadMoreCalls, 1);
    });

    testWidgets('shows end of list caption when hasMore is false', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildSubject(
          state: const PaginatedListState<String>.loaded(
            items: ['Item 1'],
            currentPage: 1,
            hasMore: false,
          ),
        ),
      );

      expect(find.text(t.pagination.endOfList), findsOneWidget);
    });
  });
}
