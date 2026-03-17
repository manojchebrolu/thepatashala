import 'package:flutter/material.dart';

import 'addStaff.dart';
import 'addStudent.dart';

class CreateUserPage extends StatefulWidget {
  const CreateUserPage({super.key});

  @override
  State<CreateUserPage> createState() =>
      _CreateUserPageState();
}

class _CreateUserPageState
    extends State<CreateUserPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F6F8),

      appBar: AppBar(
        automaticallyImplyLeading: false, // ✅ removes back button
        backgroundColor: Colors.white,
        title: const Text("Create User"),
        centerTitle: true,

      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              child:  ElevatedButton(onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const Addstudent()),
                );
              }, child: Text("Register Student",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,        // button color
                  foregroundColor: Colors.white,       // text color
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10,),
            SizedBox(
              width: double.infinity,
              child:  ElevatedButton(onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const Addstaff()),
                );
              },
                child: Text("Register Staff"
              ,  style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,        // button color
                  foregroundColor: Colors.white,       // text color
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10,),
            SizedBox(
              width: double.infinity,
              child:  ElevatedButton(onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const Addstudent()),
                );
              },
                child: Text("Create a Event"
                ,style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,        // button color
                  foregroundColor: Colors.white,       // text color
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
           ],
        ),
      ),
    );
  }



}