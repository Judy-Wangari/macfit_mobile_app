import 'package:flutter/material.dart';

class Bundles extends StatefulWidget {
  const Bundles({super.key});

  @override
  State<Bundles> createState() => _BundlesState();
}

class _BundlesState extends State<Bundles> {
  @override
  Widget build(BuildContext context) {
     double width = MediaQuery.of(context).size.width;

    int crossAxisCount = 2;
    if (width > 600) crossAxisCount = 3;
    if (width > 1000) crossAxisCount = 4;
    if (width > 1400) crossAxisCount = 5;
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 234, 248, 254),
      appBar: AppBar(
        title: Text("Bundles"),
          backgroundColor: const Color.fromARGB(255, 211, 238, 250),
      ),
      
        body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16), // ✅ better spacing
          child: Column(
            children: [

              const SizedBox(height: 10),

              const Text(
                "Bundles and Pricing",
                style: TextStyle(fontSize: 28),
              ),

              const SizedBox(height: 10),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "click on a bundle to subscribe",
                  style: TextStyle(
                    fontSize: 20,
                    fontStyle: FontStyle.italic,
                    color: Color.fromARGB(255, 122, 218, 253),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // ✅ FIXED GRID 1 (Pricing)
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1.6,
                children: [

                  Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.access_time, color: Color(0xFF0097A7), size: 40),
                        Text("Daily Pass", style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("500 Ksh"),
                      ],
                    ),
                  ),

                  Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.calendar_today, color: Color(0xFF0097A7), size: 40),
                        Text("1 Month", style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("2,500 Ksh"),
                      ],
                    ),
                  ),

                  Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.calendar_month, color: Color(0xFF0097A7), size: 40),
                        Text("3 Months", style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("5,000 Ksh"),
                      ],
                    ),
                  ),

                  Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.history, color: Color(0xFF0097A7), size: 40),
                        Text("6 Months", style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("25,000 Ksh"),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Card(
                elevation: 2,
                child: Container(
                  width: double.infinity, // ✅ makes it stretch full width
                  padding: const EdgeInsets.all(10),
                  child: const Column(
                    children: [
                      Icon(Icons.workspace_premium, color: Color(0xFF0097A7), size: 50),
                      Text(
                        "Annual Premium",
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      Text("40,000 Ksh — Best Value!"),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                "What's included in your bundle.",
                style: TextStyle(
                  fontSize: 20,
                  fontStyle: FontStyle.italic,
                  color: Color.fromARGB(255, 122, 218, 253),
                ),
              ),

              const SizedBox(height: 20),

              // ✅ FIXED GRID 2 (Features)
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1.6,
                children: [

                  Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.run_circle, color: Color(0xFF0097A7), size: 40),
                        Text("Gym Access", style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),

                  Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.sports_gymnastics, color: Color(0xFF0097A7), size: 40),
                        Text("Yoga", style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),

                  Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.line_weight, color: Color(0xFF0097A7), size: 40),
                        Text("Personal Training", style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),

                  Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.food_bank, color: Color(0xFF0097A7), size: 40),
                        Text("Nutrition Plan", style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),

                  Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.shower, color: Color(0xFF0097A7), size: 40),
                        Text("Locker & Shower", style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),

                  Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.wifi, color: Color(0xFF0097A7), size: 40),
                        Text("Free WIFI", style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              const Text(
                "How to join MacFit Gym",
                style: TextStyle(fontSize: 27),
              ),

              const SizedBox(height: 20),

              const Text("1. Visit our gym or website and choose a bundle.",style: TextStyle(fontSize: 22),),
              const Text("2. Fill in your registration form.",style: TextStyle(fontSize: 22),),
              const Text("3. Make your payment via M-Pesa, card, or cash.",style: TextStyle(fontSize: 22),),
              const Text("4. Receive your membership card and start training!",style: TextStyle(fontSize: 22),),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}