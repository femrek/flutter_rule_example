import 'package:dart_network_layer_core/dart_network_layer_core.dart';
import 'package:flutter_rule_example/data/network/commands/paginated_get_command.dart';
import 'package:flutter_rule_example/data/network/dtos/json_list_dto.dart';
import 'package:flutter_rule_example/data/network/dtos/photo_dto.dart';

/// Network command for `GET /photos?_page=<page>&_limit=<limit>`.
class GetPhotosCommand extends PaginatedGetCommand<PhotoDto> {
  new({required super.page, required super.limit});

  @override
  String get path => '/photos';

  @override
  SchemaFactory<JsonListDto<PhotoDto>> get defaultResponseFactory =>
      PhotoDto.listFactory;
}
