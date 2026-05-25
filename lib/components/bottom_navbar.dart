// import 'package:flutter/material.dart';
// import 'package:macfit_app/pages/home_page.dart';
// import 'package:macfit_app/pages/progress.dart';
// import 'package:macfit_app/pages/workouts.dart';

// class BottomNavbar extends StatefulWidget {
//   const BottomNavbar({super.key});

//   @override
//   State<BottomNavbar> createState() => _BottomNavbarState();
// }

// class _BottomNavbarState extends State<BottomNavbar> {
//    int currentIndex= 0;
//   final List<Widget> pages =[
//     HomePage(),
//     Workouts(),
//     Progress()
//   ];
//   @override
//   Widget build(BuildContext context) {
//     return NavigationBar(
//               onDestinationSelected: 
//               (index) => setState(() {
//                currentIndex = index; 
//               }),
//             destinations: [
//               NavigationDestination(icon: Icon(Icons.home_max_outlined), label: "Home"),
//               NavigationDestination(icon: Icon(Icons.sports_gymnastics), label: "Workouts"),
//               NavigationDestination(icon: Icon(Icons.show_chart), label: "progress"),
//               // NavigationDestination(icon: Icon(Icons.local_activity), label: "Activity")
//                ],
//             );  
//   }
// }