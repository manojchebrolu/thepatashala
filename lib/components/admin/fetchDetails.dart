import 'package:flutter/material.dart';


import 'fetchStudent.dart';
import 'fetchFee.dart';
import 'fetchStaff.dart';

class Fetchdetails extends StatefulWidget {

  const Fetchdetails({super.key});

  @override
  State<Fetchdetails> createState() => _FetchdetailsState();
}

class _FetchdetailsState extends State<Fetchdetails> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Fetch Details"),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              child:  ElevatedButton(onPressed: () {
                  Navigator.push(context,
                  MaterialPageRoute(builder: (context)=>Fetchstudent()));
              }, child: Text("Student Details",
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
                Navigator.push(context,
                    MaterialPageRoute(builder: (context)=>Fetchstaff()));
              },
                child: Text("Staff Details",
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
                Navigator.push(context,
                    MaterialPageRoute(builder: (context)=>Fetchfee()));
              },
                child: Text("fee Details",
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
