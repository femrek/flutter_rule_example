import 'package:dart_network_layer_core/dart_network_layer_core.dart';

/// Generic [Schema] wrapper for top-level JSON array responses.
class JsonListDto<T> extends Schema {
  const new({required this.items});

  final List<T> items;

  @override
  String toLogString() => 'JsonListDto<$T>(count: ${items.length})';
}

/// Generic [JsonSchemaFactory] decoding a top-level JSON array into a
/// [JsonListDto].
class JsonListSchemaFactory<T> extends JsonSchemaFactory<JsonListDto<T>> {
  const new(this._itemFromJson);

  final T Function(Map<String, dynamic> json) _itemFromJson;

  @override
  JsonListDto<T> fromJson(dynamic json) {
    final list = json as List<dynamic>;
    final items = list
        .map((item) => _itemFromJson(item as Map<String, dynamic>))
        .toList(growable: false);
    return JsonListDto<T>(items: items);
  }
}
