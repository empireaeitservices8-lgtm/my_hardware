/// Standardized error model passed across all API error callbacks.
class AppError {
  final String message;
  final int? statusCode;
  final dynamic data;

  const AppError({
    required this.message,
    this.statusCode,
    this.data,
  });

  factory AppError.fromJson(Map<String, dynamic> json, {int? statusCode}) {
    final rawMessage = json['message'] ??
        json['error'] ??
        json['detail'] ??
        'Something went wrong. Please try again.';
    return AppError(
      message: rawMessage.toString(),
      statusCode: statusCode ?? (json['statusCode'] as int?),
      data: json['data'] ?? json,
    );
  }

  Map<String, dynamic> toJson() => {
        'message': message,
        'statusCode': statusCode,
        'data': data,
      };

  @override
  String toString() =>
      'AppError(statusCode: $statusCode, message: $message, data: $data)';
}
