import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:macfit_app/constants.dart';
import 'package:http/http.dart' as http;
import 'package:macfit_app/pages/add_equipment.dart';

class Equipment extends StatefulWidget {
  const Equipment({super.key});

  @override
  State<Equipment> createState() => _EquipmentState();
}

class _EquipmentState extends State<Equipment> {
  List<dynamic>? data=[];
  bool isLoading = true;
   @override
  void initState(){
    super.initState();
    loadData();
  }

Future<void> loadData() async {
  try{
    var result = await getData();
    setState(() {
      data = result;
      isLoading = false;
    });
  }catch(e){
   print(e);
  }
}
 final storage = FlutterSecureStorage();

 Future<String?> getToken() async{
  String? token = await storage.read(key: 'token');//all
  return token;
 }

 Future<List> getData() async{
  final token = await getToken();
  final url = Uri.parse('$baseUrl/api/getEquipment');
  final response = await http.get(url,
  headers: {
    // "Accept" : "application/json",
    "Content-Type" : "application/json",
    "Authorization":"Bearer $token",
  },
  );
  if (response.statusCode == 200){
    return jsonDecode(response.body);
    
  }else{
    throw Exception("Failed to load data");
  }
 }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text("Equipment"),
          backgroundColor: const Color.fromARGB(255, 211, 238, 250),
      ),
      body:isLoading?Center(child: CircularProgressIndicator(),):ListView.builder(itemCount: data?.length, itemBuilder: (context, index){
        return Card(
    child: Padding(
      padding: EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(data?[index]['model_no']),
          Text('name: ${data?[index]['name']}'),
          Text('usage: ${data?[index]['usage']}'),
          Text('value: ${data?[index]['value']}'),
          Text('status: ${data?[index]['status']}'),
        
        ],
      ),
    ),
  );
        
      } , ),
       floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddEquipment()),
          );
          loadData(); // refresh list after coming back
        },
        child: Icon(Icons.add),
      ),
    
      );
  }
}