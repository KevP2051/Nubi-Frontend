class ApiFieldError {
  const ApiFieldError({required this.field, required this.message});

  final String field;
  final String message;

  factory ApiFieldError.fromJson(Map<String, dynamic> json) => ApiFieldError(
        field: json['field'] as String? ?? '',
        message: json['message'] as String? ?? '',
      );

  @override
  String toString() => '$field: $message';
}