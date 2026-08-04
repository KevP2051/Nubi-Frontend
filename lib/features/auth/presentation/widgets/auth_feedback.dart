import 'package:flutter/widgets.dart';

import '../../../../core/error/api_exception.dart';
import '../../../../core/widgets/nubi_snackbar.dart';

void showAuthError(
  BuildContext context,
  ApiException error, {
  void Function(String field, String message)? onField,
}) {
  if (error.isValidation && error.errors.isNotEmpty && onField != null) {
    for (final e in error.errors) {
      onField(e.field, e.message);
    }
    return;
  }

  var message = error.detail.isNotEmpty ? error.detail : error.title;
  if (error.isRateLimited && error.retryAfterSeconds != null) {
    message = '$message Intenta de nuevo en ${error.retryAfterSeconds}s.';
  }

  NubiSnackbar.show(context, message: message, tone: NubiSnackTone.error);
}