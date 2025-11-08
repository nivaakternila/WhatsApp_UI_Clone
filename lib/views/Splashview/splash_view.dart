import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cheatbox/views/Homeview/home_view.dart' hide HomeView;

import '../HomeView/home_view.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    print("i am from initstate");
    super.initState();
    Timer(Duration(
      seconds: 3,
    ), () {
      //navigate
      Navigator.push(context, MaterialPageRoute(builder: (context){
        return const HomeView();

      }));
    });
  }
  @override
  Widget build(BuildContext context) {
    print("i am from build");

    return Scaffold(
      body:Center(
          child: Image.asset(
            "assets/images/logo.jpg",
            width: 80,
            height: 80,

          )
      ) ,
    );
  }
}
