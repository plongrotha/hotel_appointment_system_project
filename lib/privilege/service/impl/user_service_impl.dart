import 'package:doctor_appointment_system/privilege/dto/user/response/user_response.dart';
import 'package:doctor_appointment_system/privilege/dto/user/user_create_request.dart';
import 'package:doctor_appointment_system/privilege/model/user.dart';
import 'package:doctor_appointment_system/privilege/repository/user_repository.dart';
import 'package:doctor_appointment_system/privilege/service/mapper/user_mapper.dart';
import 'package:doctor_appointment_system/privilege/service/user_service.dart';

class UserServiceImpl extends UserService {
  final UserRepository repository;

  UserServiceImpl(this.repository);

  @override
  Future<UserDto> createUser(UserCreateRequest request) async {
    User user = UserMapper.toEntity(request);
    await repository.save(user);
    return UserMapper.toDto(user);
  }
}
