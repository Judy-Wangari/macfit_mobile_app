import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 234, 248, 254),
      appBar: AppBar(
        title: Text("Profile"),
          backgroundColor: const Color.fromARGB(255, 211, 238, 250),
      ),
    );
  }
}