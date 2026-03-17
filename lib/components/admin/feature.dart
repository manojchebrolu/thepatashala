import 'package:flutter/material.dart';

import 'createClass.dart';

class AdminEventFeePage extends StatefulWidget {
  const AdminEventFeePage({super.key});

  @override
  State<AdminEventFeePage> createState() =>
      _AdminEventFeePageState();
}

class _AdminEventFeePageState
    extends State<AdminEventFeePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F6F8),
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
                      builder: (_) => const CreateClass()),
                );
              }, child: Text("create a new class",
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

          ],
        ),
      ),
    );
  }
}