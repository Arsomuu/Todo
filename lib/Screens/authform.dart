import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthForm extends StatefulWidget {
  const AuthForm({super.key});

  @override
  State<AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<AuthForm> {
  final _formkey = GlobalKey<FormState>();
  var _email = '';
  var _password = '';
  var _username = '';
  bool _islogin = true;

  startAuthentication() async {
    final isValid = _formkey.currentState!.validate();
    FocusScope.of(context).unfocus();

    if (isValid) {
      _formkey.currentState!.save();
      submitform(_email, _password, _username);
    }
  }

  submitform(String email, String password, String username) async {
    final auth = FirebaseAuth.instance;
    UserCredential authResult;

    try {
      if (_islogin) {
        authResult = await auth.signInWithEmailAndPassword(
            email: email, password: password);
      } else {
        authResult = await auth.createUserWithEmailAndPassword(
            email: email, password: password);
        String uid = authResult.user!.uid;
        await FirebaseFirestore.instance.collection('users').doc(uid).set({
          'username': username,
          'email': email,
        });
      }
    } catch (error) {
      print(error);
    }
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Padding(
      padding: const EdgeInsets.only(left: 30.0),
      child: Container(
        height: 600.0,
        width: 350.0,
        child: ListView(
          children: <Widget>[
            Padding(padding: EdgeInsets.all(20.0)),
            Form(
                key: _formkey,
                child: Column(
                  children: [
                    Image.network(
                      "https://media.giphy.com/media/v1.Y2lkPTc5MGI3NjExa3M4czN3dDN0aGoyZDA2YXc0dzViZXRtMWFqNXZ2eWEzNXh3NWpmaSZlcD12MV9zdGlja2Vyc19zZWFyY2gmY3Q9cw/kO7UD7DjZuFZx94Jf5/giphy.gif",
                      height: 120,
                    ),
                    SizedBox(height: 20),
                    TextFormField(
                      validator: (value) {
                        if (value!.isEmpty || !value.contains('@')) {
                          return 'Please Enter a Valid Email';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        _email = value!;
                      },
                      keyboardType: TextInputType.emailAddress,
                      key: ValueKey('email'),
                      decoration: InputDecoration(
                        labelText: 'Email',
                        hintText: 'Enter your mail',
                        border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(10.0))),
                      ),
                    ),
                    if (!_islogin)
                      Padding(
                        padding: const EdgeInsets.only(top: 10.0),
                        child: TextFormField(
                          onSaved: (value) {
                            _username = value!;
                          },
                          keyboardType: TextInputType.emailAddress,
                          key: ValueKey('username'),
                          decoration: InputDecoration(
                            labelText: 'Username',
                            hintText: 'Enter your username',
                            border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10.0))),
                          ),
                        ),
                      ),
                    SizedBox(
                      height: 10.0,
                    ),
                    TextFormField(
                      validator: (value) {
                        if (value!.isEmpty || value.length < 7) {
                          return 'Please Enter a Valid pass';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        _password = value!;
                      },
                      keyboardType: TextInputType.emailAddress,
                      key: ValueKey('password'),
                      decoration: InputDecoration(
                        labelText: 'Password',
                        hintText: 'Enter your password',
                        border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(10.0))),
                      ),
                      obscureText: true,
                    ),
                    SizedBox(height: 40.0),
                    Container(
                      height: 50.0,
                      width: 160.0,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.0),
                        color: Colors.blue,
                      ),
                      child: ElevatedButton(
                          onPressed: () {
                            startAuthentication();
                          },
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.pinkAccent,
                              minimumSize: const Size.fromHeight(60.0),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              )),
                          child: Text(
                            _islogin ? 'Login' : 'Signup',
                            style: TextStyle(
                              fontSize: 20.0,
                              color: Colors.white,
                            ),
                          )),
                    ),
                    SizedBox(
                      height: 10.0,
                    ),
                    Container(
                      child: TextButton(
                          onPressed: () {
                            setState(() {
                              _islogin = !_islogin;
                            });
                          },
                          child: Text(
                            _islogin
                                ? 'Create an account'
                                : 'I already have an account',
                            style: TextStyle(
                              fontSize: 18.0,
                              color: Colors.pinkAccent,
                            ),
                          )),
                    )
                  ],
                ))
          ],
        ),
      ),
    );
  }
}
