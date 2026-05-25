import 'package:flutter/material.dart';

class DietPlan extends StatefulWidget {
  const DietPlan({super.key});

  @override
  State<DietPlan> createState() => _DietPlanState();
}

class _DietPlanState extends State<DietPlan> {
  @override
  Widget build(BuildContext context) {
     double width = MediaQuery.of(context).size.width;

    int crossAxisCount = 2;
    if (width > 600) crossAxisCount = 3;
    if (width > 1000) crossAxisCount = 4;
    if (width > 1400) crossAxisCount = 5;
    return Scaffold(
      // appBar: AppBar(
      //   title: Text("Welcome Home"),
      //   backgroundColor: Color.fromARGB(255, 209, 239, 252),
      //   centerTitle: true,
      // ),
       body: SingleChildScrollView(
           child:Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text("Diet Plan",
              style: TextStyle(
                fontSize: 28,
                color: const Color.fromARGB(255, 0, 8, 11)
              ),
              ),
            ),
            SizedBox(height: 10,),
           
            SizedBox(height: 20,),
          

              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.2,
                children: [
                  Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.free_breakfast, color: Color(0xFF0097A7), size: 40),
                        Text("Breakfast", style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("1 Boiled egg"),
                        Text("1 Slice whole wheat toast"),
                      ],
                    ),
                  ),
                  Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.wb_sunny, color: Color(0xFF0097A7), size: 40),
                        Text("Lunch", style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("Grilled chicken breast"),
                        Text("1 cup mixed greens"),
                        Text("1/2 tps olive oil"),
                      ],
                    ),
                  ),
                  Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.dinner_dining, color: Color(0xFF0097A7), size: 40),
                        Text("Dinner", style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("Baked Salmon"),
                        Text("1/2 cup steamed broccoli"),
                        Text("1/2 cup quinoa"),
                      ],
                    ),
                  ),
                  Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.apple, color: Color(0xFF0097A7), size: 40),
                        Text("Snack", style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("1 small Apple"),
                      ],
                    ),
                  ),
                ],
              ),
             SizedBox(height: 30,),
            // ANNUAL PREMIUM (Full Width)
            Card(
              elevation: 2,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    const Icon(Icons.food_bank_sharp, color: Color(0xFF0097A7), size: 50),
                    const Text("Daily Nutrition Summary", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    const Text("A balanced diet plan designed to fuel your workouts and support your fitness goals."),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20,),
          ]
            ),
        
    ),
    );
  }
}