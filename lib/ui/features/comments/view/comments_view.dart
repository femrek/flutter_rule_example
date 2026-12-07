import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/domain/models/comment.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_state.dart';
import 'package:flutter_rule_example/ui/core/widgets/paginated_list_view.dart';
import 'package:flutter_rule_example/ui/features/comments/view/widgets/comment_list_tile.dart';
import 'package:flutter_rule_example/ui/features/comments/viewmodel/comments_cubit.dart';
import 'package:material_ui/material_ui.dart';

/// Presentation screen displaying paginated [Comment] items.
class CommentsView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);
    final cubit = context.read<CommentsCubit>();

    return Scaffold(
      appBar: AppBar(title: Text(translations.comments.title)),
      body: BlocBuilder<CommentsCubit, PaginatedListState<Comment>>(
        builder: (context, state) {
          return PaginatedListView<Comment>(
            state: state,
            onLoadMore: cubit.loadMore,
            onRefresh: cubit.refresh,
            onRetry: cubit.loadInitial,
            itemBuilder: (context, comment) =>
                CommentListTile(comment: comment),
          );
        },
      ),
    );
  }
}
