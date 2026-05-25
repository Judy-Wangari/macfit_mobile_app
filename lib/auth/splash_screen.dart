import 'dart:async';

import 'package:flutter/material.dart';
import 'package:macfit_app/auth/login.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState(){
    super.initState();
    Timer(Duration(seconds: 1),(){
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=>Login()));
    });
  }
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [
             const Color.fromARGB(255, 96, 255, 218),
             const Color.fromARGB(255, 152, 252, 252),
             const Color.fromARGB(255, 217, 253, 253)
          ],
          begin: Alignment.topLeft,
          end:Alignment.bottomRight
           )
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo.png'),
            Text("Macfit App", style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              // fontStyle: FontStyle.italic,
              color: Colors.black
            ),)
          
          ],
        ),
      ),
    );
  }
}