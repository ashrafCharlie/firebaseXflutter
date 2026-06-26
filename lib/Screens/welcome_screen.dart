import 'package:firebase_x_flutter/Screens/login_screen.dart';
import 'package:firebase_x_flutter/Screens/registration_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body:Center(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Welcome, Let's Start!",style: GoogleFonts.alice(
                fontWeight: FontWeight.bold,
                fontSize: 50.0

              ),),
              Icon(Icons.chat_bubble,size: 200,),
              SizedBox(height: 15.0,),
              Card(
                margin: EdgeInsets.symmetric(horizontal: 15.0,vertical: 15.0),
                child: TextButton(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                }, child: Text("Login Screen")),
              ),
              Card(
                margin: EdgeInsets.symmetric(horizontal: 15.0,vertical: 15.0),
                child: TextButton(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>RegistrationScreen()));
                }, child: Text("Register  Screen")),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
