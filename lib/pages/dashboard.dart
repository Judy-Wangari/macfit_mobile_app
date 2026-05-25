import 'package:flutter/material.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text("Welcome Home"),
      //   backgroundColor: Color.fromARGB(255, 209, 239, 252),
      //   centerTitle: true,
      // ),
      body: ListView(
        children: [
          Container(
            child: Image.asset("assets/images/landscape3.jpg")
          ),
          Container(
            child: Image.asset("assets/images/landscape1.jpg")
          ),
          Container(
          child: Image.asset("assets/images/ba1.jpg")),
         
        ],
      ),
      
    );
  }
}