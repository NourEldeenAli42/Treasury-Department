import 'package:flutter/material.dart';
import 'package:treasury_department/routing/app_router.dart';
import 'package:treasury_department/utils/Database/db_connector.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DBConnector.initialize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.appRouter,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.orange),
      ),
    );
  }
}
