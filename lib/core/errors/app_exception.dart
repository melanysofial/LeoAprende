class AppException implements Exception {
  const AppException({required this.message, this.code = 'unknown'});

  final String message;
  final String code;

  @override
  String toString() => 'AppException($code): $message';
}
