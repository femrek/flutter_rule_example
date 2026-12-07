import 'package:flutter_rule_example/domain/models/todo.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:material_ui/material_ui.dart';

/// Displays a single [Todo] item with completion state inside a paginated list.
class TodoListTile extends StatelessWidget {
  const new({required this.todo, super.key});

  final Todo todo;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final translations = Translations.of(context);
    final statusLabel = todo.completed
        ? translations.todos.completed
        : translations.todos.pending;

    return Card(
      child: ListTile(
        leading: Icon(
          todo.completed
              ? Icons.check_circle_outline
              : Icons.radio_button_unchecked,
          color: todo.completed
              ? theme.colorScheme.primary
              : theme.colorScheme.onSurfaceVariant,
          semanticLabel: statusLabel,
        ),
        title: Text(todo.title, style: theme.textTheme.titleSmall),
        subtitle: Text(
          translations.todos.meta(id: todo.id, userId: todo.userId),
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        trailing: Chip(label: Text(statusLabel)),
      ),
    );
  }
}
