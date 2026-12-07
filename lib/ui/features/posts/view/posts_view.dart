import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/domain/models/post.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_state.dart';
import 'package:flutter_rule_example/ui/core/widgets/paginated_list_view.dart';
import 'package:flutter_rule_example/ui/features/posts/view/widgets/post_list_tile.dart';
import 'package:flutter_rule_example/ui/features/posts/viewmodel/posts_cubit.dart';
import 'package:material_ui/material_ui.dart';

/// Presentation screen displaying paginated [Post] items.
class PostsView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);
    final cubit = context.read<PostsCubit>();

    return Scaffold(
      appBar: AppBar(title: Text(translations.posts.title)),
      body: BlocBuilder<PostsCubit, PaginatedListState<Post>>(
        builder: (context, state) {
          return PaginatedListView<Post>(
            state: state,
            onLoadMore: cubit.loadMore,
            onRefresh: cubit.refresh,
            onRetry: cubit.loadInitial,
            itemBuilder: (context, post) => PostListTile(post: post),
          );
        },
      ),
    );
  }
}
