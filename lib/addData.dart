import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Addstudent extends StatefulWidget {
  const Addstudent({super.key});

  @override
  State<Addstudent> createState() => _AddstudentState();
}

class _AddstudentState extends State<Addstudent> {

  void submitForm() async
  {
    /// 1️⃣ Create Parent
    DocumentReference parentRef =
    await FirebaseFirestore.instance.collection("parents").add({
      "name": parentName.text.trim(),
      "phone": parentPhone.text.trim(),
      "email": parentEmail.text.trim(),
      "aadharNumber": parentaadharNumber.text.trim(),
      "relation": relation.text.trim(),
    });
    print("parent");
    print(parentRef);

    //create a parent autentication
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: parentEmail.text.trim(),
        password:"password"
    );

    /// Get Parent ID
    String parentId = parentRef.id;

    /// 2️⃣ Create Student with parentId
    await FirebaseFirestore.instance.collection("students").add({
      "name": name.text.trim(),
      "dob": dob.text.trim(),
      "place": place.text.trim(),
      "aadharNumber": aadharNumber.text.trim(),
      "class": className.text.trim(),
      "DOJ": DOJ.text.trim(),
      "parentId": parentId
    });
  }



  TextEditingController name = TextEditingController();
  TextEditingController  dob= TextEditingController();
  TextEditingController place = TextEditingController();
  TextEditingController aadharNumber= TextEditingController();
  TextEditingController className = TextEditingController();
  TextEditingController rollNumber = TextEditingController();
  TextEditingController DOJ= TextEditingController();
  TextEditingController parentName= TextEditingController();
  TextEditingController parentPhone= TextEditingController();
  TextEditingController parentEmail= TextEditingController();
  TextEditingController parentaadharNumber= TextEditingController();
  TextEditingController relation= TextEditingController();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Student"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Container(
            padding: EdgeInsets.all(10),
            margin: EdgeInsets.all(10),
            child: Column(
                children: [
                  inputField("Name", name),
                  inputField("Date of Birth", dob),
                  inputField("Class", className),
                  inputField("Roll No", rollNumber),
                  inputField("Place", place),
                  inputField("Aadhar Number", aadharNumber),
                  inputField("Date of Joining", DOJ),
                  inputField("Parent Name", parentName),
                  inputField("Parent Phone", parentPhone),
                  inputField("Parent Email", parentEmail),
                  inputField("Parent Aadhar Number", parentaadharNumber),
                  inputField("Relation", relation),
                  SizedBox(height: 10,),
                  ElevatedButton(onPressed: (){
                    submitForm();
                  },
                      child: Text("Add Student"),
                      style: ElevatedButton.styleFrom()
                  )
        
                ]
            )
        ),
      ),
    );
  }

  Widget inputField(
      String label,
      TextEditingController controller,
      {bool obscure = false}) {
    return Padding(
      padding:
      const EdgeInsets.symmetric(
          vertical: 8),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(
              borderRadius:
              BorderRadius.circular(
                  12)),
        ),
      ),
    );
  }
}
