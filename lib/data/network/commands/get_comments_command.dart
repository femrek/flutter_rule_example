import 'package:dart_network_layer_core/dart_network_layer_core.dart';
import 'package:flutter_rule_example/data/network/commands/paginated_get_command.dart';
import 'package:flutter_rule_example/data/network/dtos/comment_dto.dart';
import 'package:flutter_rule_example/data/network/dtos/json_list_dto.dart';

/// Network command for `GET /comments?_page=<page>&_limit=<limit>`.
class GetCommentsCommand extends PaginatedGetCommand<CommentDto> {
  new({required super.page, required super.limit});

  @override
  String get path => '/comments';

  @override
  SchemaFactory<JsonListDto<CommentDto>> get defaultResponseFactory =>
      CommentDto.listFactory;
}
