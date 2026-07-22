import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/hobby_provider.dart';
import 'screens/home_screen.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => HobbyProvider(),
      child: const HobbyTrackerApp(),
    ),
  );
}

class HobbyTrackerApp extends StatelessWidget {
  const HobbyTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hobby Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}