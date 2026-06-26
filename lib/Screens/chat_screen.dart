import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_x_flutter/Screens/login_screen.dart';
import 'package:firebase_x_flutter/Screens/registration_screen.dart';
import 'package:firebase_x_flutter/Screens/welcome_screen.dart';
import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  TextEditingController messageController = TextEditingController();
  FirebaseFirestore _fireStore = FirebaseFirestore.instance;
  FirebaseAuth _auth = FirebaseAuth.instance;
  bool isLoggedIn = false;

  void cheackLogStatus() {
    final user = _auth.currentUser;
    if (user != null) {
      isLoggedIn = true;
    } else {
      isLoggedIn = false;
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    cheackLogStatus();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoggedIn) {
      return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Text("ASH CHAT"),
          actions: [
            IconButton(
              onPressed: () {
                setState(() {
                  isLoggedIn = false;
                });
                _auth.signOut();
                if (!mounted) return;
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => WelcomeScreen()),
                );
              },
              icon: Icon(Icons.logout),
            ),
            TextButton(
              onPressed: () async {
                if (_auth.currentUser == null) return;
                try {
                  await _auth.currentUser!.delete();
                  setState(() {
                    isLoggedIn = false;
                  });
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RegistrationScreen(),
                    ),
                  );
                } catch (e) {
                  throw Exception("User not found");
                }
              },
              child: Text(
                "Delete Account",
                style: TextStyle(color: Colors.red),
              ),
            ),

            //forget password
            TextButton(onPressed: () {}, child: Text("Forget Password?")),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              //chats
              Expanded(
                child: StreamBuilder(
                  stream: _fireStore
                      .collection('messages')
                      .orderBy('time', descending: true)
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return Center(
                        child: CircularProgressIndicator(color: Colors.blue),
                      );
                    }
                    final docs = snapshot.data!.docs;
                    return ListView.builder(
                      reverse: true,
                      itemCount: docs.length,
                      itemBuilder: (context, index) {
                        final bool isMe =
                            _auth.currentUser!.uid == docs[index]["uid"];
                        return Align(
                          alignment: isMe
                              ? Alignment.centerRight
                              : AlignmentGeometry.centerLeft,
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              children: [
                                Text(docs[index]['sender']),
                                Container(
                                  decoration: BoxDecoration(
                                    color: isMe
                                        ? Colors.blue
                                        : Colors.pink[200],
                                    borderRadius: BorderRadius.only(
                                      bottomLeft: Radius.circular(25.0),
                                      bottomRight: Radius.circular(25.0),
                                      topRight: isMe? Radius.circular(0.0):Radius.circular(25.0),
                                      topLeft: isMe?Radius.circular(25.0): Radius.circular(0.0)
                                    ),

                                  ),
                                  margin: EdgeInsets.symmetric(
                                    horizontal: 15.0,
                                    vertical: 10.0,
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 15.0,
                                    vertical: 12.0,
                                  ),
                                  child: Text(docs[index]['text'],style: TextStyle(
                                    fontSize: 15.0,
                                    color: Colors.white,

                                  ),),

                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              // //typebox,//send button
              TextField(
                controller: messageController,
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  suffix: TextButton(
                    onPressed: () async {
                      if (_auth.currentUser == null) {
                        print("You are not looged in !");
                        return;
                      }
                      try {
                        if (messageController.text.isEmpty) {
                          print("msg is empty!");
                          return;
                        }
                        String textMsg = messageController.text.trim();
                        messageController.clear();
                        await _fireStore.collection('messages').add({
                          "text": textMsg,
                          "sender": _auth.currentUser!.email,
                          'uid': _auth.currentUser!.uid,
                          "time": FieldValue.serverTimestamp(),
                        });

                      } catch (e) {
                        throw Exception("ERROR:$e");
                      }
                    },
                    child: Text("Send"),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  filled: true,
                  fillColor: Colors.pinkAccent[50],
                  hintText: "Type something....",
                ),
              ),
              //
            ],
          ),
        ),
      );
    } else {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 20.0),
              Text("You are not logged in"),

              GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => WelcomeScreen()),
                  );
                },
                child: Container(child: Text("Login or Register Firse!")),
              ),
            ],
          ),
        ),
      );
    }
  }
}
