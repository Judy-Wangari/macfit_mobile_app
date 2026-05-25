import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:macfit_app/auth/login.dart';
import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:macfit_app/constants.dart';


class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
    bool isPasswordHidden = true;
    bool isConfirmPasswordHidden = true;
    final formKey = GlobalKey<FormState>();
    final TextEditingController nameController = TextEditingController();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController phoneNumberController = TextEditingController();
     final TextEditingController genderController = TextEditingController();
    final TextEditingController dobController = TextEditingController();
     final TextEditingController gymLocationController = TextEditingController();
   

    final TextEditingController passwordController = TextEditingController();
    final TextEditingController confirmPasswordController = TextEditingController();

    String? validateName(String? value){
      if(value == null || value.trim().isEmpty){
          return "Name is required";
      }
      if(value.length < 3 ){
        return "Name must be atleast three characters";
      }
      return null;
    }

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

    String? validatePhoneNumber(String? value){
        if(value == null || value.trim().isEmpty){
        return "Enter Phone number";
        }
      if(value.length !=10 && value.length !=13){ 
        return "Enter a valid number , +254..or 07..";
      }
      final RegExp kenyanPhoneRegex = RegExp( r'^(?:\+254|0)(?:7\d{8}|1\d{8})$');
      if(!kenyanPhoneRegex.hasMatch(value)){
        return "Phone Number can only be numbers.";
      }
      return null;

    }

    String? validateDob(String? value){
      if(value == null || value.trim().isEmpty){
        return "Enter date of birth";
      }
      return null;
    }

    String? validateGymLocation(String? value){
      if(value == null || value.trim().isEmpty){
        return "Enter Gym Location";
      }
      return null;
    }

  String? validatePassword(String? value){
    if(value == null || value.trim().isEmpty){
    return "Enter Password";
    }
    if(passwordController.text.trim() != confirmPasswordController.text.trim()){
      return "Passwords don't match";
    }
    return null;
  }


    Future<void> register()async{
      
    //     //check that the form is dully filled
    if(formKey.currentState!.validate()){
       //validations have passed
       final url =Uri.parse("$baseUrl/api/register");
        try{
       final response = await http. post(
        url,
        headers : {
          'Accept' : 'application/json',
          'content-Type' : 'application/json'
        },
        body: jsonEncode({
            'name': nameController.text,
            'email': emailController.text,
            'password': passwordController.text,
            'phoneNumber': phoneNumberController.text,
            'role_id': 4,
            'gender': genderController.text,
            'dob': dobController.text,
            'gymLocation': gymLocationController.text,
    }),
     );
        final data = jsonDecode(response.body);
        if(response.statusCode == 201) {
          ScaffoldMessenger.of(context).
          showSnackBar(
            SnackBar(content: Text (data['message']),backgroundColor: const Color.fromARGB(255, 74, 195, 100) )
            );
            Navigator.of(context).push(MaterialPageRoute(builder: (context)=> Login()));
        }else{
          ScaffoldMessenger.of(context).
          showSnackBar(
            SnackBar(content: Text (data['message']), backgroundColor: Colors.red,),
            );
        }
    }catch(e){
      ScaffoldMessenger .of(context).
          showSnackBar(
            SnackBar(content: Text('Exception $e '), backgroundColor: const Color.fromARGB(255, 54, 244, 143),),
            );
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return  Scaffold(
     backgroundColor: const Color.fromARGB(255, 234, 248, 254),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                
                     Center(
                       child: Padding(padding: const EdgeInsets.only(top:55),
                            // child: Text('Login',
                            //     style: TextStyle(
                            //     color: const Color.fromARGB(255, 114, 199, 191),
                            //     fontSize: 27,
                            //     fontWeight: FontWeight.bold,
                            //     ),),
                            child : Padding(
                              padding: const EdgeInsets.only(bottom:8.0),
                              child: Icon(Icons.app_registration, size: 50, ),
                            ),
                            ),
                     ),
                     SizedBox(height: 10,),
                     TextFormField(
                      validator: validateName,
                      controller: nameController ,
                              decoration: InputDecoration(
                                // icon: Icon(Icons.email),
                                prefixIcon: Icon(Icons.person),
                                label:Text("Name"),
                                  border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10))
                              ),
                            ),
                          SizedBox(height: 10,),
                          
                          TextFormField(
                             validator: validateEmail,
                            controller: emailController ,
                              decoration: InputDecoration(
                                // icon: Icon(Icons.email),
                                prefixIcon: Icon(Icons.email),
                                label:Text("Email"),
                                  border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10))
                              ),
                            ),
                          SizedBox(height: 10,),
                          TextFormField(
                             validator: validatePhoneNumber,
                            controller: phoneNumberController ,
                              decoration: InputDecoration(
                                // icon: Icon(Icons.email),
                                prefixIcon: Icon(Icons.phone),
                                label:Text("Phone Number"),
                                  border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10))
                              ),
                            ),
                          SizedBox(height: 10,),
                          
                          TextFormField(
                            controller: genderController ,
                            //  obscureText: true,//doesn't display on plain text when typing
                              decoration: InputDecoration(
                                // icon: Icon(Icons.lock),
                                 prefixIcon: Icon(Icons.people),
                                 
                                label:Text("Gender"),
                                  border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10))
                              ),
                            ),
                            TextFormField(
                             validator: validateDob,
                            controller: dobController ,
                              decoration: InputDecoration(
                                // icon: Icon(Icons.email),
                                prefixIcon: Icon(Icons.calendar_month),
                                label:Text("DOB"),
                                  border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10))
                              ),
                            ),
                          SizedBox(height: 10,),
                          TextFormField(
                             validator: validateGymLocation,
                            controller: gymLocationController ,
                              decoration: InputDecoration(
                                // icon: Icon(Icons.email),
                                prefixIcon: Icon(Icons.location_city),
                                label:Text("Gym Location"),
                                  border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10))
                              ),
                            ),
                          SizedBox(height: 10,),
                            SizedBox(height: 10,),
                           TextFormField(
                             validator: validatePassword,
                            controller: passwordController ,
                             obscureText: isPasswordHidden,//doesn't display on plain text when typing
                              decoration: InputDecoration(
                                // icon: Icon(Icons.lock),
                                 prefixIcon: Icon(Icons.lock),
                                 suffixIcon: IconButton(onPressed: (){
                                  setState(() {
                                    isPasswordHidden = !isPasswordHidden;
                                  });
                                 },
                                 icon: Icon(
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
                            SizedBox(height: 8,),
                            TextFormField(
                               validator: validatePassword,
                              controller: confirmPasswordController,
                             obscureText: isConfirmPasswordHidden,//doesn't display on plain text when typing
                              decoration: InputDecoration(
                                // icon: Icon(Icons.lock),
                                 prefixIcon: Icon(Icons.lock),
                                 suffixIcon: IconButton(onPressed: (){
                                  setState(() {
                                    isConfirmPasswordHidden = !isConfirmPasswordHidden;
                                  });
                                 },
                                 icon: Icon(
                                   isConfirmPasswordHidden
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility
                                  ),
                                  ),
                                label:Text("Confirm Password"),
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
                                child: TextButton(onPressed: register,
                                 child: Text("Register"))),
                                GestureDetector(
                                  onTap: () => {
                                    Navigator.of(context).push(
                                      MaterialPageRoute<void>(builder: (context) => Login()),
                                      ),
                                  },
                                  child: RichText (text: TextSpan(children: [
                                    TextSpan(text: "Do you have an account?"),
                                    TextSpan(text: "Login",
                                    style: TextStyle(
                                    color: Colors.brown, // Change color to your preference
                                    // fontSize: 24,
                                     fontWeight: FontWeight.bold,
                                     decoration: TextDecoration.underline,
                                     decorationThickness: 2.0,
                                    ),
                                   recognizer: TapGestureRecognizer(),
                                   )
                                  ]),
                                  ),
                                )
               ],
            ),
          ),
      ),
    );
    
  }
}