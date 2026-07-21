class ErrorModel implements Exception {
  final String status;
  final String code;
  final String message;

  ErrorModel({required this.status, required this.code, required this.message});

  factory ErrorModel.fromJson(Map<String, dynamic> json) {
    return ErrorModel(
      status: json['status'] ?? 'error',
      code: json['code'] ?? 'unknown',
      message: json['message'] ?? 'Something went wrong',
    );
  }

  @override
  String toString() => message;
}
