import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:eco_app/controller/habit_controller.dart';
import 'package:eco_app/view/home_view.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => HabitController(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HabitController>(
      builder: (context, controller, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode:
              controller.darkMode ? ThemeMode.dark : ThemeMode.light,
          home: const HomeView(),
        );
      },
    );
  }
}