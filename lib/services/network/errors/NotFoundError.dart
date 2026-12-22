class NotFoundError {
  final String detail;

  NotFoundError({required this.detail});

  factory NotFoundError.fromJson(Map<String, dynamic> json) {
    final _detail = json["detail"] ?? "Unknown";
    return NotFoundError(detail: _detail);
  }
}

// status: 404
// Body: {"detail":"User Not Found"}
