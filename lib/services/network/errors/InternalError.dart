class InternalError {
  final String msg;
  InternalError({required this.msg});

  factory InternalError.fromJson(Map<String, dynamic> json) {
    final _msg = json["detail"] ?? "Unknown Server Issue";
    return InternalError(msg: "ServerIssue: $_msg");
  }
}
