import 'package:doctor_appointment_system/common/base/mapper/base_mapper.dart';
import 'package:doctor_appointment_system/privilege/dto/user/response/user_response.dart';
import 'package:doctor_appointment_system/privilege/dto/user/user_create_request.dart';
import 'package:doctor_appointment_system/privilege/model/user.dart';

class UserMapper extends BaseMapper<User> {
  @override
  User fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      firstname: json['firstname'],
      lastname: json['lastname'],
      email: json['email'],
    );
  }

  @override
  Map<String, dynamic> toJson(User object) {
    return {
      'id': object.id,
      'firstname': object.firstname,
      'lastname': object.lastname,
      'email': object.email,
    };
  }

  static User toEntity(UserCreateRequest request) {
    return User(
      firstname: request.firstname,
      lastname: request.lastname,
      email: request.email,
      phone: request.phone,
    );
  }

  static UserDto toDto(User user) {
    return UserDto(
      id: user.id.toString(),
      fullname: "${user.firstname} ${user.lastname}",
      email: user.email,
    );
  }
}
