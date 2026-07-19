import 'package:doctor_appointment_system/common/base/response/response_message.dart';

class PageResponse<T> {
  int? page;
  int? size;
  int? total;
  int? totalPage;
  List<T>? result;
  ResponseMessage? message = ResponseMessage.success();
}
