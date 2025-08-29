import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:todo/Screens/AddTodo.dart';
import 'package:google_fonts/google_fonts.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String uid = '';

  @override
  void initState() {
    super.initState();
    getUid();
  }

  getUid() async {
    final FirebaseAuth auth = FirebaseAuth.instance;
    final user = auth.currentUser;
    setState(() {
      uid = user!.uid;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink[100],
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              "To do <3",
              style: GoogleFonts.pacifico(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: Colors.pinkAccent,),
            ),
            Expanded(child: Container()),
            GestureDetector(
              onTap: () {
                FirebaseAuth.instance.signOut();
              },
              child: const Icon(Icons.exit_to_app),
            ),
          ],
        ),
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('tasks')
              .doc(uid)
              .collection('userTasks')
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return const Center(child: Text("No tasks available"));
            }

            return ListView.builder(
              itemCount: snapshot.data!.docs.length + 1, // +1 for the cat gif on top
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      children: [
                        Image.network(
                          "https://media.giphy.com/media/v1.Y2lkPTc5MGI3NjExa3M4czN3dDN0aGoyZDA2YXc0dzViZXRtMWFqNXZ2eWEzNXh3NWpmaSZlcD12MV9zdGlja2Vyc19zZWFyY2gmY3Q9cw/5TVqhrOy4RHW7CyhGV/giphy.gif",
                          height: 100,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Your Tasks 🐾",
                          style: GoogleFonts.pacifico(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: Colors.pinkAccent,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                // 👇 Show Firestore tasks after gif
                final task = snapshot.data!.docs[index - 1];
                return Card(
                  child: ListTile(
                    title: Text(task['title']),
                    subtitle: Text(task['description']),
                    trailing: IconButton(
                      onPressed: () {
                        FirebaseFirestore.instance
                            .collection('tasks')
                            .doc(uid)
                            .collection('userTasks')
                            .doc(task.id)
                            .delete();
                      },
                      icon: const Icon(Icons.delete),
                    ),
                  ),
                );
              },
            );

          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => AddTodo()));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
