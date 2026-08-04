import 'package:flutter_test/flutter_test.dart';
import 'package:nubi/core/error/api_exception.dart';
import 'package:nubi/core/error/error_code.dart';
import 'package:nubi/main.dart';

ApiException _problem(int status, ErrorCode code) => ApiException(
      code: code,
      status: status,
      title: 't',
      detail: 'd',
    );

void main() {
  test('a ProblemDetail is never retried — it is the definitive answer', () {
    // The bug this guards: a 404 "no plan for this month" was retried 10 times
    // with backoff, so the Plan tab spun for ~40s instead of showing its
    // empty state.
    expect(nubiRetry(0, _problem(404, ErrorCode.resourceNotFound)), isNull);
    expect(nubiRetry(0, _problem(400, ErrorCode.validationFailed)), isNull);
    expect(nubiRetry(0, _problem(409, ErrorCode.resourceConflict)), isNull);
  });

  test('transport failures still retry with backoff', () {
    expect(nubiRetry(0, ApiException.network()), isNotNull);
    expect(nubiRetry(0, Exception('socket')), isNotNull);
  });
}
