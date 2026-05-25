import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:macfit_app/constants.dart';
import 'package:http/http.dart' as http;
import 'package:macfit_app/pages/add_exercise.dart';

class Workouts extends StatefulWidget {
  const Workouts({super.key});

  @override
  State<Workouts> createState() => _WorkoutsState();
}

class _WorkoutsState extends State<Workouts> {
  List<dynamic>? data = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    try {
      var result = await getData();
      setState(() {
        data = result;
        isLoading = false;
      });
    } catch (e) {
      print(e);
    }
  }

  final storage = FlutterSecureStorage();

  Future<String?> getToken() async {
    String? token = await storage.read(key: 'token');
    return token;
  }

  Future<List> getData() async {
    final token = await getToken();
    final url = Uri.parse('$baseUrl/api/exercises');
    final response = await http.get(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load exercises");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Exercises',   
         style: TextStyle(
              color: Color(0xFF0277BD),
              fontWeight: FontWeight.bold,
            ),),
        centerTitle: true,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: EdgeInsets.all(12),
              itemCount: data?.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Color.fromARGB(255, 209, 239, 252),
                      child: Text(
                        '${index + 1}',
                        style: TextStyle(
                          color: Color(0xFF0277BD),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(
                      data?[index]['name'],
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text('Reps: ${data?[index]['reps']}'),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
          backgroundColor: Color.fromARGB(255, 169, 219, 248),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddExercise()),
          );
          loadData();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}