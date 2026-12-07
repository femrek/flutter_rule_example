import 'package:dart_network_layer_core/dart_network_layer_core.dart';
import 'package:flutter_rule_example/data/network/commands/paginated_get_command.dart';
import 'package:flutter_rule_example/data/network/dtos/json_list_dto.dart';
import 'package:flutter_rule_example/data/network/dtos/todo_dto.dart';

/// Network command for `GET /todos?_page=<page>&_limit=<limit>`.
class GetTodosCommand extends PaginatedGetCommand<TodoDto> {
  new({required super.page, required super.limit});

  @override
  String get path => '/todos';

  @override
  SchemaFactory<JsonListDto<TodoDto>> get defaultResponseFactory =>
      TodoDto.listFactory;
}
