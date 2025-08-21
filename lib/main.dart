import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather/provider/WeatherProvider.dart';
import 'package:weather/screens/home_screen.dart';

void main() {
  runApp(
      ChangeNotifierProvider(create: (_)=> WeatherProvider(),
      child: const MyApp() ,)
      );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather app',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomeScreen(),
    );
  }
}

