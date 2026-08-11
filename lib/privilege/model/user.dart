import 'package:doctor_appointment_system/common/base/entity/base_entity.dart';

class User extends BaseEntity {
  String? firstname;
  String? lastname;
  String? username;
  String? phone;
  String? email;
  bool? isAdmin;
  bool? isNew;
  String? avatar;

  User({
    required this.firstname,
    required this.lastname,
    required this.email,
    this.phone,
    String? username,
    this.avatar,
    this.isAdmin,
    this.isNew,
    super.id,
    super.status,
  }) : username = username ?? "${firstname!}.${lastname!}".toLowerCase();
}
