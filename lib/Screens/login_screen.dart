import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_x_flutter/Screens/chat_screen.dart';
import 'package:firebase_x_flutter/Screens/registration_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
final TextEditingController _email = TextEditingController();
final  TextEditingController _password = TextEditingController();
  final _auth = FirebaseAuth.instance;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // logo
              Icon(Icons.flutter_dash_rounded, size: 100, color: Colors.indigo),
              SizedBox(height: 25),
              //Hello again
              Text(
                "Login Again!",
                style: GoogleFonts.alice(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 25),
              //welcome back , you've been missed!
              Text(
                "Welcome back,you've been missed!",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,color: Colors.deepPurpleAccent),
              ),
              SizedBox(height: 25),
              //email field
              Padding(
                padding: const EdgeInsets.all(25.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.0),
                    color: Colors.white,
                  ),
                  child: TextField(
                    controller: _email,
                    textAlign: TextAlign.center,
                    decoration: InputDecoration(
                      hintText: "Email",
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),

              //password field
              Padding(
                padding: const EdgeInsets.all(25.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.0),
                    color: Colors.white,
                  ),
                  child: TextField(
                    controller: _password,
                    textAlign: TextAlign.center,
                    decoration: InputDecoration(
                      hintText: "Password",
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 15.0),
              //sign in button
              InkWell(
                onTap: () async {
                  try {
                   final logUser =    await _auth.signInWithEmailAndPassword(
                        email: _email.text.trim(), password: _password.text.trim());
                   if(logUser.user == null) return;
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>ChatScreen()));
                  }catch(e){
                    showDialog(context: context, builder: (context) {
                      return AlertDialog(
                        content: Text("Failed to login:$e"),

                      );
                    },);
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Container(
                    padding: EdgeInsets.all(10.0),
                    decoration: BoxDecoration(
                      color: Colors.deepPurpleAccent,
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    width: double.infinity,
                    child: Align(
                      alignment: Alignment.center,
                      child: Text(
                        "Login",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12.0),
              //not a member? register now
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Not a member?",style: TextStyle(
                    color: Colors.black
                  ),),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RegistrationScreen(),
                        ),
                      );
                    },
                    child: Text(
                      "register now",
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
