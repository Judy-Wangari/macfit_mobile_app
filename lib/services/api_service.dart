import 'package:http/http.dart' as http;
import '../constants.dart';
import 'dart:convert';//let us encode/decode json

class ApiService {

//register-response is a map
static Future<Map<String,dynamic>> register({
  required String name,
  required String email,
  required String password,
})async{
  //method

  try{
    final url = Uri.parse('$baseUrl/register');
    //sent the user request
    final response = await http.post(url,headers: {
      'Content-Type' : 'application/json',
      'Accept' : 'application/json'
    },
    body: jsonEncode({
      'name' : name,
      'email': email,
      'password' : password,
      'password_confirmation': password
    }));
    final data = jsonDecode(response.body);
    if(response.statusCode == 201){
      return {'Success' : true, 'data': data};
    }else{
      return{'syccess':false, 'errors': data};
    }
  }
  catch(e){
    return{'success':false, 'errors':'Network Error $e'};


  }

}

}