import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';
import 'package:provider/provider.dart';
import 'package:time_tracker/providers/project_provider.dart';
import 'package:time_tracker/screens/project_management_screen.dart';
import 'package:time_tracker/screens/task_management_screen.dart';
import './providers/task_provider.dart';

import 'screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initLocalStorage();

  runApp(MyApp(localStorage: localStorage));
}

class MyApp extends StatelessWidget {
  final LocalStorage localStorage;

  const MyApp({Key? key, required this.localStorage}): super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProjectProvider(localStorage)),
        ChangeNotifierProvider(create: (_) => TaskProvider(localStorage))
      ],
      child: MaterialApp(
        title: 'Flutter time tracker',
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/': (context) => HomeScreen(),
          '/manage_projects': (context) => ProjectManagementScreen(),
          '/manage_tasks': (context) => TaskManagementScreen(),
        },
      ),
    );
  }
}

