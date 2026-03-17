import 'package:flutter/material.dart';

class Studentcard extends StatelessWidget {
  const Studentcard({super.key});

  @override
  Widget build(BuildContext context,) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              child:Text("Name: manoj"),
            ),
            SizedBox(height: 10,),
            SizedBox(
              width: double.infinity,
              child:Text("Class: 10"),
            ),
            SizedBox(height: 10,),
            SizedBox(
              width: double.infinity,
              child:Text("Section: A"),
            ),
            SizedBox(height: 10,),
            SizedBox(
              width: double.infinity,
              child:Text("Roll No: 1"),
            ),
            SizedBox(height: 10,),
            SizedBox(
              width: double.infinity,
              child: Text("email:manoj"),
            )

          ],
        ),
      ),
    );
  }
}
