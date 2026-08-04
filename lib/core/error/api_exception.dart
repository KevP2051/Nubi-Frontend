import 'api_field_error.dart';
import 'error_code.dart';

class ApiException implements Exception {
  const ApiException({
    required this.code,
    required this.status,
    required this.title,
    required this.detail,
    this.type,
    this.instance,
    this.errors = const [],
    this.retryAfterSeconds,
    this.traceId,
  });

  final ErrorCode code;
  final int status;
  final String title;
  final String detail;
  final String? type;
  final String? instance;
  final List<ApiFieldError> errors;
  final int? retryAfterSeconds;
  final String? traceId;

  bool get isValidation => code == ErrorCode.validationFailed;
  bool get isUnauthenticated =>
      code == ErrorCode.unauthenticated ||
      code == ErrorCode.tokenExpired ||
      code == ErrorCode.tokenInvalid ||
      code == ErrorCode.invalidCredentials;
  bool get isRateLimited => code == ErrorCode.rateLimitExceeded;
  bool get isNotFound => code == ErrorCode.resourceNotFound;
  bool get isConflict =>
      code == ErrorCode.resourceConflict || code == ErrorCode.emailAlreadyExists;
  bool get isBusinessRule => code == ErrorCode.businessRuleViolation;

  String? errorFor(String field) {
    for (final e in errors) {
      if (e.field == field) return e.message;
    }
    return null;
  }

  factory ApiException.fromProblemDetail(Map<String, dynamic> json, {int? status}) {
    final errorsJson = json['errors'];
    final List<ApiFieldError> parsedErrors = errorsJson is List
        ? errorsJson
            .whereType<Map<String, dynamic>>()
            .map(ApiFieldError.fromJson)
            .toList(growable: false)
        : const [];

    return ApiException(
      code: ErrorCode.fromWireName(json['code'] as String?),
      status: (json['status'] as int?) ?? status ?? 0,
      title: json['title'] as String? ?? 'Ha ocurrido un error',
      detail: json['detail'] as String? ?? '',
      type: json['type'] as String?,
      instance: json['instance'] as String?,
      errors: parsedErrors,
      retryAfterSeconds: json['retryAfterSeconds'] is int
          ? json['retryAfterSeconds'] as int
          : (json['retryAfterSeconds'] as num?)?.toInt(),
      traceId: json['traceId'] as String?,
    );
  }

  factory ApiException.network([String? detail]) => ApiException(
        code: ErrorCode.unknown,
        status: 0,
        title: 'No pudimos conectarnos',
        detail: detail ?? 'Revisa tu conexión e inténtalo de nuevo.',
      );

  @override
  String toString() => 'ApiException($status $code): $detail';
}