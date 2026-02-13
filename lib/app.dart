import 'package:flutter/material.dart';
import 'package:recipes_dummy_json/presentation/screen/recipes_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.from(colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink)),
      home: RecipesScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
