import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:macfit_app/pages/equipment.dart';

import 'package:macfit_app/pages/book_appointment.dart';
import 'package:macfit_app/pages/bundles.dart';
import 'package:macfit_app/pages/dashboard.dart';
import 'package:macfit_app/pages/diet_plan.dart';
import 'package:macfit_app/pages/our_gyms.dart';
import 'package:macfit_app/pages/profile.dart';

import 'package:macfit_app/pages/workouts.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState(){
    super.initState();
    loadUserData();
  }
  Map<String,dynamic>? user;
  String? nameOfUser;

  int currentIndex = 0;
  List<Widget> pages = [
    Dashboard(),
    Workouts(),
    DietPlan(),
  ];
  final  storage = FlutterSecureStorage();
Future<void>? loadUserData() async{
String? storedUser = await storage.read(key: 'user');
setState(() {
    user = storedUser != null ? jsonDecode(storedUser) : null;
    nameOfUser = user?['name'];
    
});
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Welcome $nameOfUser "),
        backgroundColor: Color.fromARGB(255, 209, 239, 252),
        centerTitle: true,
      ),
     drawer: Drawer(
              backgroundColor: Color.fromARGB(255, 234, 248, 254),
                child: ListView(
                  padding: EdgeInsets.only(top: 10),
                  children: [
                      Column(
                        children: [
                        Center(
                          child: Row(
                            // mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.person,
                              size: 50, ),
                              Text("Judy",
                              style: TextStyle(
                              fontSize: 18, // Increase text size
                              fontWeight: FontWeight.bold, // Optional: make it bolder
                            ),
                              )
                            ],
                          ),
                        ),
                      //   Center(
                      //     child: Row(
                      //       // mainAxisAlignment: MainAxisAlignment.center,
                      //       children: [
                      //         Icon(Icons.star_border_sharp, color: const Color.fromARGB(255, 122, 249, 238),  size: 15,),
                      //         Text("Rating",
                      //         style: TextStyle(
                      //         fontSize: 15, // Increase text size
                      //         fontWeight: FontWeight.bold, // Optional: make it bolder
                      //       ),)
                      //     ],),
                      //   )
                      ],
                      ),
                      ListTile(
                          title: Text("Book Appointment"),
                        leading: Icon(Icons.book_rounded),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (context) => BookAppointment (),
                            ),
                            );
                        },
                            ),
                            ListTile(title: Text("Bundles"),
                            leading: Icon(Icons.card_membership),
                            onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (context) => Bundles(),
                            ),
                            );
                            },
                            ),
                            ListTile(title: Text("Our Gyms"),
                            leading: Icon(Icons.fitness_center),
                            onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (context) => OurGyms(),
                            ),
                            );
                            },
                            ),
                            ListTile(title: Text("Equipment"),
                            leading: Icon(Icons.precision_manufacturing),
                             onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (context) => Equipment(),
                            ),
                            );
                            },
                            ),
                            ListTile(title: Text("Profile"),
                            leading: Icon(Icons.person),
                            onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (context) => Profile(),
                            ),
                            );
                            }, 
                            ),
                            SizedBox(height: 210,),
                            ListTile(title: Text("Logout"),
                            leading: Icon(Icons.login)),
                          ],
                        ),
              ),
                body:  pages[currentIndex],
                  bottomNavigationBar: NavigationBar(
                    selectedIndex: currentIndex,
                    onDestinationSelected: (index){
                      setState(() {
                        currentIndex = index;
                      });
                      },
                      destinations:[
                        NavigationDestination(icon: Icon(Icons.home_max_outlined), label: "Home"),
                        NavigationDestination(icon: Icon(Icons.sports_gymnastics), label: "Workouts"),
                        NavigationDestination(icon: Icon(Icons.food_bank_rounded), label: "Diet Plan"),
                       
                       ]
                  ),
    );
  }
}