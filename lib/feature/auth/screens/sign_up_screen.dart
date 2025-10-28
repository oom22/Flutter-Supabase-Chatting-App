import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(children: [
          
          TextField(controller: emailController,),
          TextField(controller: passwordController,),
          ElevatedButton(onPressed: (){

            
          }, child: Text('Sign Up'))
      
      ])),
    );
  }
}
