import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';
import 'package:shelf/shelf_io.dart' as io;

Future<void> main() async {
  final router = Router();

  router.get("/", (Request request) {
    return Response.ok("Welcome to the Doctor Appointment System!");
  });

  // Add more routes for your doctor appointment system here

  final handler = const Pipeline()
      .addMiddleware(logRequests())
      .addHandler(router.call);

  final server = await io.serve(handler, 'localhost', 8080);
  print('Server listening on port ${server.port}');
}
