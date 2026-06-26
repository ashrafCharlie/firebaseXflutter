import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_x_flutter/Screens/chat_screen.dart';
import 'package:firebase_x_flutter/Screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  TextEditingController _email = TextEditingController();
  TextEditingController _password = TextEditingController();

  
  final _auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Center(
          child:Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              //Logo
              Flexible(
                child: Icon(
                  Icons.flutter_dash_rounded,
                  color: Colors.lightBlue,
                  size: 200.0,
                ),
              ),
              //Create Account
              Text("Create Account",style: GoogleFonts.alice(
                color: Colors.blueAccent,
                fontWeight: FontWeight.bold,
                fontSize: 40.0,
              ),),
              SizedBox(height: 30.0,),
              Column(
                children: [
                  //Email field
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25.0),
                    child: Container(
                      decoration:BoxDecoration(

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
                    padding: const EdgeInsets.symmetric(horizontal: 25.0,vertical: 10.0),
                    child: Container(
                      decoration:BoxDecoration(

                        borderRadius: BorderRadius.circular(15.0),
                        color: Colors.white,
                      ),
                      child: TextField(
                       controller: _password,
                        obscureText: true,
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          hintText: "Password",
                          border: InputBorder.none,

                        ),
                      ),

                    ),
                  ),
                  SizedBox(height: 15.0,),
                  //Create Account
                  Padding(
                    padding: EdgeInsetsGeometry.symmetric(horizontal: 25.0),
                    child: InkWell(
                      onTap: () async  {
                        try {
                    final newUser =  await  _auth.createUserWithEmailAndPassword(
                              email: _email.text, password: _password.text);
                    if(newUser.user == null) return;
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>ChatScreen()));
                        }catch(e){
                          showDialog(context: context, builder: (context) {
                            return AlertDialog(
                              content: Text("Failed:$e"),

                            ); 
                          },);
                        }
                      },
                        child: Container(
                          padding: EdgeInsets.all(12.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15.0),
                            color: Colors.green,
                          ),
                          width: double.infinity,
                            child: Center(child: Text("Create Account",style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15.0,
                            ),
                            ),
                            ),
                        ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15.0,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  //Already have an account?
                  Text("Already have an account?",style: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                    fontSize: 15.0,
                  ),),
                  //Login
                  InkWell(
                   onTap:  (){

                     Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                    },
                    child: Text("Login",style: TextStyle(
                      color: Colors.blueAccent,
                      fontWeight: FontWeight.bold,
                      fontSize: 15.0,
                    ),
                    ),
                  ),
                ],
              )

            ],
          ),
        ),
      ),
    );
  }
}


