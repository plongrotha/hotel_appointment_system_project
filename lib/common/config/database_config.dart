import 'package:mongo_dart/mongo_dart.dart';

class DatabaseConfig {
  static late Db database;

  static Future<void> connect() async {
    try {
      database = await Db.create(
        "mongodb://plongrotha_mongo:password123@localhost:27017/doctor_appointment?authSource=admin",
      );
      await database.open();
      await ensureExistCollection();
      print("database connected");
    } catch (e) {
      print("MongoDB is false to connect $e");
    }
  }

  static Future<void> ensureExistCollection() async {
    final getAllCollections = await database.getCollectionNames();

    if (getAllCollections.isEmpty) {
      await database.createCollection("doctors");
      await database.createCollection("patients");
      await database.createCollection("appointments");
      await database.createCollection("hospitals");
    }
  }

  static DbCollection collection(String name) {
    return database.collection(name);
  }
}
