import 'package:flutter/material.dart';

class OurGyms extends StatefulWidget {
  const OurGyms({super.key});

  @override
  State<OurGyms> createState() => _OurGymsState();
}

class _OurGymsState extends State<OurGyms> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 234, 248, 254),
      appBar: AppBar(
        title: Text("Our Gyms"),
          backgroundColor: const Color.fromARGB(255, 211, 238, 250),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text("Our Gyms are located at;",
              style: TextStyle(
                fontSize: 24,
                color: const Color.fromARGB(255, 3, 22, 30)
              ),
              ),
            ),
            SizedBox(height: 10,),
             Align(
             alignment: Alignment.centerLeft,
             child: 
            Text("1. CBD.",
             style: TextStyle(
              fontSize: 20,
             
              color: const Color.fromARGB(255, 3, 22, 30)
            ),
        ),
             ),
         SizedBox(height: 10,),
          Align(
             alignment: Alignment.centerLeft,
             child: 
         Text("2. Madaraka.",
             style: TextStyle(
              fontSize: 20,
             
              color: const Color.fromARGB(255, 3, 22, 30)
            ),
        ),
          ),
         SizedBox(height: 10,),
          Align(
             alignment: Alignment.centerLeft,
             child: 
         Text("3. Westlands.",
             style: TextStyle(
              fontSize: 20,
             
              color: const Color.fromARGB(255, 3, 22, 30)
            ),
        ),
          ),
         SizedBox(height: 10,),
          Align(
             alignment: Alignment.centerLeft,
             child: 
         Text("4. Buruburu.",
             style: TextStyle(
              fontSize: 20,
             
              color: const Color.fromARGB(255, 3, 22, 30)
            ),
        ),
          ),
         SizedBox(height: 10,),
          ]
        ),
      ),
    );
  }
}