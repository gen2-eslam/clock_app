import 'package:clock_app2/utils/constans/constans_string.dart';
import 'package:clock_app2/utils/services/database_helper.dart';
import 'package:clock_app2/utils/services/notificatio_service.dart';
import 'package:clock_app2/utils/theme/theme_app.dart';
import 'package:clock_app2/view/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  NotificationService.initializeNotification();
  NotificationService.requestNotificationPermission();
  DatabaseHelper.instance.database;

  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: ConstanceString.appName,
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),

      theme: ThemeApp.darkTheme,
    );
  }
}
