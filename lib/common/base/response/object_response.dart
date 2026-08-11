import 'package:doctor_appointment_system/common/base/response/response_message.dart';

class ObjectResponse<T> {
  T? result;
  ResponseMessage? message = ResponseMessage.success();
  ObjectResponse({this.result, ResponseMessage? message})
    : message = message ?? ResponseMessage.success();
  Map<String, dynamic> toJson(
    Map<String, dynamic> Function(T value) converter,
  ) {
    return {
      "result": result == null ? null : converter(result as T),
      "message": message?.toJson(),
    };
  }
}
