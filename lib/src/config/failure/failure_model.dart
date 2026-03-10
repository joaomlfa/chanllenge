class FailureModel {
  final String message;
  final int? code;
  final String? errorServerMessage;
  final FailureType failureType;

  const FailureModel({
    required this.message,
    this.code,
    this.errorServerMessage,
    this.failureType = FailureType.httpError,
  });
}

enum FailureType { httpError, noDataError }
