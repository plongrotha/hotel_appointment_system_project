import 'package:doctor_appointment_system/common/base/response/response_message.dart';

class ObjectResponse<T> {
  T? result;
  ResponseMessage? message = ResponseMessage.success();
}
