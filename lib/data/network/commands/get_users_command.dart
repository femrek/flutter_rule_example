import 'package:dart_network_layer_core/dart_network_layer_core.dart';
import 'package:flutter_rule_example/data/network/commands/paginated_get_command.dart';
import 'package:flutter_rule_example/data/network/dtos/json_list_dto.dart';
import 'package:flutter_rule_example/data/network/dtos/user_dto.dart';

/// Network command for `GET /users?_page=<page>&_limit=<limit>`.
class GetUsersCommand extends PaginatedGetCommand<UserDto> {
  new({required super.page, required super.limit});

  @override
  String get path => '/users';

  @override
  SchemaFactory<JsonListDto<UserDto>> get defaultResponseFactory =>
      UserDto.listFactory;
}
