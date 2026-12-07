import 'package:dart_network_layer_core/dart_network_layer_core.dart';
import 'package:flutter_rule_example/data/network/commands/paginated_get_command.dart';
import 'package:flutter_rule_example/data/network/dtos/album_dto.dart';
import 'package:flutter_rule_example/data/network/dtos/json_list_dto.dart';

/// Network command for `GET /albums?_page=<page>&_limit=<limit>`.
class GetAlbumsCommand extends PaginatedGetCommand<AlbumDto> {
  new({required super.page, required super.limit});

  @override
  String get path => '/albums';

  @override
  SchemaFactory<JsonListDto<AlbumDto>> get defaultResponseFactory =>
      AlbumDto.listFactory;
}
