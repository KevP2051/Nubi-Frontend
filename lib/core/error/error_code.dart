enum ErrorCode {

  validationFailed('VALIDATION_FAILED'),
  malformedRequest('MALFORMED_REQUEST'),

  unauthenticated('UNAUTHENTICATED'),
  invalidCredentials('INVALID_CREDENTIALS'),
  tokenExpired('TOKEN_EXPIRED'),
  tokenInvalid('TOKEN_INVALID'),

  accessDenied('ACCESS_DENIED'),

  resourceNotFound('RESOURCE_NOT_FOUND'),

  methodNotAllowed('METHOD_NOT_ALLOWED'),
  notAcceptable('NOT_ACCEPTABLE'),
  unsupportedMediaType('UNSUPPORTED_MEDIA_TYPE'),

  resourceConflict('RESOURCE_CONFLICT'),
  emailAlreadyExists('EMAIL_ALREADY_EXISTS'),

  businessRuleViolation('BUSINESS_RULE_VIOLATION'),

  rateLimitExceeded('RATE_LIMIT_EXCEEDED'),

  internalError('INTERNAL_ERROR'),

  unknown('UNKNOWN');

  const ErrorCode(this.wireName);

  final String wireName;

  static ErrorCode fromWireName(String? name) {
    if (name == null) return ErrorCode.unknown;
    for (final value in ErrorCode.values) {
      if (value.wireName == name) return value;
    }
    return ErrorCode.unknown;
  }
}