import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';

class AddTodo extends StatefulWidget{
  const AddTodo({super.key});

  @override
  State<AddTodo> createState()=> _AddTodoState();
}

class _AddTodoState extends State<AddTodo>{
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  addtasktodatabase() async{
    final FirebaseAuth auth = FirebaseAuth.instance;
    final user = auth.currentUser;
    final uid = user!.uid;
    var time = DateTime.now();

    await FirebaseFirestore.instance.collection('tasks').doc(uid).collection('userTasks').doc(time.toString()).set({
      'title' : titleController.text,
      'description' : descriptionController.text,
      'time': time.toString(),
    });
    Fluttertoast.showToast(msg: 'Task added successfully');

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: Text(
          "Add To do",
          style: GoogleFonts.pacifico(
            fontSize: 24,
            fontWeight: FontWeight.w300,
            color: Colors.white70,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        padding: EdgeInsets.all(14.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.network(
                "https://media.giphy.com/media/v1.Y2lkPTc5MGI3NjExZnIwdTc1eGZrdG93MHF0czdtOWdhd2k2ZzYydm5zN3N6MXVwcjU1OSZlcD12MV9zdGlja2Vyc19zZWFyY2gmY3Q9cw/hYVAdcvGdMooAqQjVP/giphy.gif",
            height:100,
            ),
            SizedBox(height: 10.0),
            Text(
              "Add your task cutie <3",
              style: GoogleFonts.pacifico(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: Colors.pinkAccent,
              ),
            ),
            SizedBox(height: 20.0),
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: 'Title',
                labelStyle: TextStyle(color: Colors.grey.shade700),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                )
              ),
            ),
            SizedBox(height: 15.0),
            TextField(
              controller: descriptionController,
              decoration: InputDecoration(
                  labelText: 'Description',
                  labelStyle: TextStyle(color: Colors.grey.shade700),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  )
              ),
            ),
            SizedBox(height: 35.0),
            Container(
              width: double.infinity,
              height: 50.0,

              child: ElevatedButton(onPressed: (){
                addtasktodatabase();
                Navigator.pop(context);
              },
                  child: Text('Add Todo'),
              style: ElevatedButton.styleFrom(
                backgroundColor : Colors.pink.shade300,
                padding: EdgeInsets.symmetric(horizontal: 100.0,vertical: 15.0),
                textStyle: GoogleFonts.indieFlower(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                )
              ),
              )
            )],
        ),
      ),
    );
  }
}