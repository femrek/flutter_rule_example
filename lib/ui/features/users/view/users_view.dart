import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/domain/models/user.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_state.dart';
import 'package:flutter_rule_example/ui/core/widgets/paginated_list_view.dart';
import 'package:flutter_rule_example/ui/features/users/view/widgets/user_list_tile.dart';
import 'package:flutter_rule_example/ui/features/users/viewmodel/users_cubit.dart';
import 'package:material_ui/material_ui.dart';

/// Presentation screen displaying paginated [User] items.
class UsersView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);
    final cubit = context.read<UsersCubit>();

    return Scaffold(
      appBar: AppBar(title: Text(translations.users.title)),
      body: BlocBuilder<UsersCubit, PaginatedListState<User>>(
        builder: (context, state) {
          return PaginatedListView<User>(
            state: state,
            onLoadMore: cubit.loadMore,
            onRefresh: cubit.refresh,
            onRetry: cubit.loadInitial,
            itemBuilder: (context, user) => UserListTile(user: user),
          );
        },
      ),
    );
  }
}
