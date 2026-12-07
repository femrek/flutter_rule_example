import 'package:dart_network_layer_core/dart_network_layer_core.dart';
import 'package:flutter_rule_example/data/network/dtos/json_list_dto.dart';

/// Base `GET` [RequestCommand] for JSONPlaceholder paginated list endpoints.
abstract class PaginatedGetCommand<T> extends RequestCommand<JsonListDto<T>> {
  new({required this.page, required this.limit});

  final int page;
  final int limit;

  @override
  HttpRequestMethod get method => HttpRequestMethod.get;

  @override
  List<QueryParameter> get queryParameters => [
    QueryParameter(key: '_page', value: page),
    QueryParameter(key: '_limit', value: limit),
  ];

  @override
  SchemaFactory get defaultErrorResponseFactory => AnyDataSchema.factory;
}
