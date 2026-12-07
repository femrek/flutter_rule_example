import 'package:dart_network_layer_core/dart_network_layer_core.dart';
import 'package:flutter_rule_example/data/network/commands/paginated_get_command.dart';
import 'package:flutter_rule_example/data/network/dtos/json_list_dto.dart';
import 'package:flutter_rule_example/data/network/dtos/post_dto.dart';

/// Network command for `GET /posts?_page=<page>&_limit=<limit>`.
class GetPostsCommand extends PaginatedGetCommand<PostDto> {
  new({required super.page, required super.limit});

  @override
  String get path => '/posts';

  @override
  SchemaFactory<JsonListDto<PostDto>> get defaultResponseFactory =>
      PostDto.listFactory;
}
