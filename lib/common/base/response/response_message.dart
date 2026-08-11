class ResponseMessage {
  int? code = 200;
  String? message = "Success";

  ResponseMessage({this.code, this.message});

  static ResponseMessage success() {
    return ResponseMessage();
  }

  Map<String, dynamic> toJson() {
    return {"code": code, "message": message};
  }
}
