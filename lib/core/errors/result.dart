import 'package:freezed_annotation/freezed_annotation.dart';

part 'result.freezed.dart';

/// Result pattern for error handling
@freezed
class Result<T> with _$Result<T> {
  const factory Result.success(T data) = Success<T>;
  const factory Result.failure(String message, [dynamic error]) = Failure<T>;
  
  const Result._();
  
  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is Failure<T>;
  
  T? get dataOrNull => mapOrNull(success: (s) => s.data);
  String? get errorOrNull => mapOrNull(failure: (f) => f.message);
  
  T getOrThrow() => map(
    success: (s) => s.data,
    failure: (f) => throw Exception(f.message),
  );
}
