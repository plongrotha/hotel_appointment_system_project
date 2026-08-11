import 'package:doctor_appointment_system/common/config/database_config.dart';
import 'package:doctor_appointment_system/routes/user_router.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;

Future<void> main() async {
  await DatabaseConfig.connect();

  final router = userRouter();
  router.mount('/', userRouter().call);

  final handler = const Pipeline()
      .addMiddleware(logRequests())
      .addHandler(router.call);
  final server = await io.serve(handler, 'localhost', 8080);
  print('Server listening on port ${server.port}');
}
