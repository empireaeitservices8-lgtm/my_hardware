/// Base exception type for structured domain and network errors.
class AppException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic data;

  const AppException(
    this.message, {
    this.statusCode,
    this.data,
  });

  @override
  String toString() =>
      'AppException(statusCode: $statusCode, message: $message)';
}

class NetworkException extends AppException {
  const NetworkException([
    super.message = 'No internet connection available.',
  ]);
}

class UnauthorizedException extends AppException {
  const UnauthorizedException([
    super.message = 'Unauthorized access. Please sign in again.',
  ]) : super(statusCode: 401);
}

class ValidationException extends AppException {
  const ValidationException(
    super.message, {
    super.data,
  }) : super(statusCode: 422);
}

class ServerException extends AppException {
  const ServerException([
    super.message = 'Internal server error. Please try again later.',
    int? statusCode,
  ]) : super(statusCode: statusCode ?? 500);
}
