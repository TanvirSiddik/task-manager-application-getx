import 'package:flutter/cupertino.dart';
import 'package:task_manager_getx/app.dart';
import 'package:task_manager_getx/data/services/auth_controller.dart';
import 'package:task_manager_getx/data/utils/api_confi.dart';
import 'package:task_manager_getx/features/auth_services.dart';
import 'package:task_manager_getx/routes/app_routes.dart';

Future<String?> initialRouteDecision() async {
  String? initialRoute = AppRoutes.signIn;

  final NetWorkResponse response = await AuthServices.getRequest(
    requestUrl: ApiConfi.profileDetailsUrl,
    storedUserToken: AuthController.accessToken,
  );
  if (response.isAuthorized) {
    initialRoute = AppRoutes.homePage;
    return initialRoute;
  } else {
    return initialRoute;
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AuthController.loadUserData();
  runApp(MyApp(initialRoute: await initialRouteDecision()));
}
