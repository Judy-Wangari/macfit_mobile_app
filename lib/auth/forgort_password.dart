
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:macfit_app/auth/login.dart';


class ForgortPassword extends StatefulWidget {
  const ForgortPassword({super.key});

  @override
  State<ForgortPassword> createState() => _ForgortPassword();
}

class _ForgortPassword extends State<ForgortPassword> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
       backgroundColor: const Color.fromARGB(255, 234, 248, 254),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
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
                            child: Icon(Icons.password_sharp, size: 50, ),
                          ),
                          ),
                   ),
                   SizedBox(height: 10,),
                 
                        
                        TextField(
                            decoration: InputDecoration(
                              // icon: Icon(Icons.email),
                              prefixIcon: Icon(Icons.email),
                              label:Text("Email"),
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
                              child: TextButton(onPressed: () {}, child: Text("send"))),
                                 SizedBox(height: 15,),
                              GestureDetector(
                                onTap: () => {
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(builder: (context) => Login()),
                                    ),
                                },
                                child: RichText (text: TextSpan(children: [
                                 
                                  TextSpan(text: "Go back to Login",
                                  style: TextStyle(
                                  color: Colors.brown, // Change color to your preference
                                  // fontSize: 24,
                                   fontWeight: FontWeight.bold,
                                   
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
    );
    
  }
}