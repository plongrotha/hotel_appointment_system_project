import 'package:doctor_appointment_system/privilege/dto/user/user_create_request.dart';

abstract class UserService {
  Future<void> createUser(UserCreateRequest request);
}
