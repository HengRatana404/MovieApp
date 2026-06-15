import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'dark_logic.dart';
import 'parent_screen.dart';

class ApiApp extends StatelessWidget {
  const ApiApp({super.key});

  @override
  Widget build(BuildContext context) {
    bool dark = context.watch<DarkLogic>().dark;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ParentScreen(),
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB04C63),
        ),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          surfaceTintColor: Colors.transparent,
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB04C63),
          brightness: Brightness.dark,
        ),
      ),
    );
  }
}
