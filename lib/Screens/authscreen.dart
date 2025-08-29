import 'package:flutter/material.dart';
import 'package:todo/Screens/authform.dart';
import 'package:google_fonts/google_fonts.dart';


class AuthScreen extends StatefulWidget{
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState()=> _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold( appBar: AppBar(
      backgroundColor: Colors.pink.shade50,
      title: Text(
        "To do <3",
        style: GoogleFonts.pacifico(
          fontSize: 24,
          fontWeight: FontWeight.w500,
          color: Colors.pinkAccent,
        ),
      ),
      centerTitle: true,
    ),
      body: const AuthForm(),
    );
  }
}