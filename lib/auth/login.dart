import 'dart:convert';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:macfit_app/auth/forgort_password.dart';
import 'package:macfit_app/auth/register.dart';
import 'package:macfit_app/constants.dart';
import 'package:macfit_app/pages/home_page.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  final formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isPasswordHidden = true;

  String? validateEmail(String? value){
      if(value == null || value.trim().isEmpty){
        return "Email is required";
      }
      final emailRegex =RegExp(
      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$'
      );
      if(!emailRegex.hasMatch(value)){
        return "Enter a valid Email";
      }
      return null;
    }

    String? validatePassword(String? value){
    if(value == null || value.trim().isEmpty){
    return "Enter Password";
    }
    return null;
  }
  final storage = FlutterSecureStorage();
  bool isLoading = false;

  Future<void> login()async{
     if(formKey.currentState!.validate()){
    setState(() {
      isLoading = true;
    });
    try{
      final url = Uri.parse("$baseUrl/api/login");
      final response = await http.post(
        url,
        headers:{
        "Accept" : 'application/json',
        "Content-Type" : 'application/json',
      },
      body: jsonEncode({
        "email":emailController.text.trim(),
        "password":passwordController.text.trim(),
      }),
      );

      final data =  jsonDecode(response.body);
     if (response.statusCode == 200) {
        final token = data['token'];
        // final user = jsonDecode(data['user']);
        final  Map user = data['user'];
        
        await storage.write(key: "token", value: token);
        await storage.write(key: "user", value: jsonEncode(user) );

        print(jsonEncode(user));
        print(token);
        
        ScaffoldMessenger.of(context,).showSnackBar(
          SnackBar(
          content: Text(data['message']),
          backgroundColor: const Color.fromARGB(255, 19, 243, 131),
          ),
        );
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => HomePage()),
        );
      }else{
        ScaffoldMessenger .of(context).showSnackBar(
          SnackBar(
            content: Text(data['message']),
          backgroundColor: const Color.fromARGB(255, 244, 54, 54),
          ),
        );
      }
    }catch(e){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$e")));
      setState(() {
        isLoading = false;
      });
    }
     }
  }


  @override
  Widget build(BuildContext context) {
    return  Scaffold(
     backgroundColor: const Color.fromARGB(255, 234, 248, 254),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                     Center(
                       child: Padding(padding: const EdgeInsets.only(top:125),
                            // child: Text('Login',
                            //     style: TextStyle(
                            //     color: const Color.fromARGB(255, 114, 199, 191),
                            //     fontSize: 27,
                            //     fontWeight: FontWeight.bold,
                            //     ),),
                            child : Padding(
                              padding: const EdgeInsets.only(bottom:8.0),
                              child: Icon(Icons.account_circle_sharp, size: 50, ),
                            ),
                            ),
                     ),
                     SizedBox(height: 15,),
                          TextFormField(
                            validator: validateEmail,
                            controller: emailController,
                              decoration: InputDecoration(
                                // icon: Icon(Icons.email),
                                prefixIcon: Icon(Icons.email),
                                label:Text("Email"),
                                  border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10))
                              ),
                            ),
                          SizedBox(height: 20,),
                           TextFormField(
                            validator: validatePassword,
                            controller: passwordController,
                             obscureText: isPasswordHidden,//doesn't display on plain text when typing
                              decoration: InputDecoration(
                                // icon: Icon(Icons.lock),
                                 prefixIcon: Icon(Icons.lock),
                                 suffixIcon: IconButton(onPressed: (){
                                  setState(() {
                                    isPasswordHidden = !isPasswordHidden;
                                  });
                                 },
                                 icon :Icon(
                                   isPasswordHidden
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility
                                  ),
                                  ),
                                 label:Text("Password"),
                                 border: OutlineInputBorder(
                                 borderRadius: BorderRadius.circular(10))
                              ),
                            ),
                            SizedBox(height: 10,),
                            //   // ElevatedButton(onPressed:(){} , child: Text('Login')),
                            //  FloatingActionButton(onPressed:(){} , 
                            //   child: Text('Login'),
                              // backgroundColor: Color.fromARGB(255, 114, 199, 191),
                             
                              //  ),
                              Container(
                                padding: EdgeInsets.only(left:80, right:80,),
                                decoration: BoxDecoration(
                                  color: Color.fromARGB(255, 200, 235, 249),
                                  borderRadius: BorderRadius.circular(26)
                                ),
                                child: TextButton(
                                  onPressed: login,
                                  child: Text("Login"),

                                   ),
                                 ),
            
                                SizedBox(height: 15),
            
                                GestureDetector(
                                    onTap: () => {
                                      Navigator.of(context).push(
                                        MaterialPageRoute<void>(builder: (context) => Register()),
                                        ),
                                    },
                                  child: RichText (
                                        text: TextSpan(
                                           children: [
                                                TextSpan(text: "Do you have an account?"),
                                                TextSpan(text: "Register",
                                                
                                                style: TextStyle(
                                                color: Colors.brown, // Change color to your preference
                                                fontWeight: FontWeight.bold,
                                                //  decoration: TextDecoration.underline,
                                                decorationThickness: 2.0,
                                                ),
                                                
                                              recognizer: TapGestureRecognizer(),
                                              ),
                                           ]
                                         ),
                                      ),
                                    ),
                                SizedBox(height: 10,),
            
                                   RichText (
                                      text: TextSpan(
                                        children: [
                                              TextSpan(text: "Forgot password?",
                                                    style: TextStyle(
                                                    color: Colors.brown, // Change color to your preference
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 15,
                                                    decorationThickness: 2.0,
                                                    ),
                                              
                                            recognizer: TapGestureRecognizer()..onTap=() {
                                              Navigator.of(context).push(
                                                MaterialPageRoute<void>(builder: (context) => ForgortPassword()
                                                ),
                                                );
                                            },
                                          ),
                                        ]
                                    ),
                                  ),
                               
               ],
            ),
          ),
      ),
    );
    
  }
}