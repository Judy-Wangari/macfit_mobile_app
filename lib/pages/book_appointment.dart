import 'package:flutter/material.dart';

class BookAppointment extends StatefulWidget {
  const BookAppointment({super.key});

  @override
  State<BookAppointment> createState() => _BookAppointmentState();
}

class _BookAppointmentState extends State<BookAppointment> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 234, 248, 254),
      appBar: AppBar(
        title: Text("Book Appointment"),
          backgroundColor: const Color.fromARGB(255, 211, 238, 250),
      ),
      
      body: Column(
        children: [
          SizedBox(height: 10,),
          TextField(
            decoration: InputDecoration(
              label: Text("Description"),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(34))
            ),
          ),
         

        ],
      ),
    );
  }
}