import 'package:dart_network_layer_core/dart_network_layer_core.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:fpdart/fpdart.dart';

/// DRY mapper translating [NetworkResult] variants into [Either<Failure, R>].
extension NetworkResultToEitherX<T extends Schema> on NetworkResult<T> {
  Either<Failure, R> toEither<R>(R Function(T data) onSuccess) {
    return switch (this) {
      SuccessResponseResult<T>(:final data) => right(onSuccess(data)),
      SpecifiedResponseResult<T>(:final statusCode, :final data) => left(
        ApiFailure(statusCode: statusCode, raw: data),
      ),
      NetworkErrorResult<T>(:final error) => left(
        NetworkFailure(error.message),
      ),
    };
  }
}
