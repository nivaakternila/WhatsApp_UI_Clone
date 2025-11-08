import 'package:cheatbox/views/HomeView/home_view.dart';
import 'package:flutter/material.dart';
import 'package:cheatbox/views/Homeview/home_view.dart' hide HomeView;
import 'package:cheatbox/views/Splashview/splash_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(

          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: HomeView()
    );
  }
}

