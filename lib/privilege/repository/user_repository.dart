import 'package:doctor_appointment_system/privilege/model/user.dart';
import 'package:doctor_appointment_system/privilege/service/mapper/user_mapper.dart';
import 'package:mongo_dart/mongo_dart.dart';

class UserRepository {
  final DbCollection database;
  final UserMapper mapper;
  UserRepository(this.database, this.mapper);

  Future<void> save(User user) async {
    await database.insertOne(mapper.toJson(user));
  }

  Future<List<User>> findAll() async {
    var result = await database.find().toList();
    return result.map(mapper.fromJson).toList();
  }
}
