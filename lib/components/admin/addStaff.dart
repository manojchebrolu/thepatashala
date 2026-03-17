import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Addstaff extends StatefulWidget {
  const Addstaff({super.key});

  @override
  State<Addstaff> createState() => _AddstaffState();
}

class _AddstaffState extends State<Addstaff> {

  final TextEditingController name = TextEditingController();
  final TextEditingController dob = TextEditingController();
  final TextEditingController place = TextEditingController();
  final TextEditingController aadharNumber = TextEditingController();
  final TextEditingController experience = TextEditingController();
  final TextEditingController phoneNumber = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController subject = TextEditingController();

  Future submitForm() async {

    if (name.text.trim().isEmpty ||
        dob.text.trim().isEmpty ||
        place.text.trim().isEmpty ||
        aadharNumber.text.trim().isEmpty ||
        experience.text.trim().isEmpty ||
        phoneNumber.text.trim().isEmpty ||
        email.text.trim().isEmpty ||
        subject.text.trim().isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("All fields are required")),
      );
      return;
    }

    try {

      /// Create Firebase Auth User
      UserCredential user = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: email.text.trim(),
        password: "password",
      );


      await FirebaseFirestore.instance.collection("users").add({
        "email": email.text.trim(),
        "role":"staff"
      });



      /// Save staff data to Firestore
      await FirebaseFirestore.instance
          .collection("staff")
          .add({
        "name": name.text.trim(),
        "dob": dob.text.trim(),
        "place": place.text.trim(),
        "aadharNumber": aadharNumber.text.trim(),
        "experience": experience.text.trim(),
        "phoneNumber": phoneNumber.text.trim(),
        "email": email.text.trim(),
        "classId":"",
        "subject": subject.text.trim(),
        "createdAt": FieldValue.serverTimestamp(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Staff Added Successfully")),
      );

      Navigator.pop(context);

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );

      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xffF4F6F8),

      appBar: AppBar(
        title: const Text("Add Staff"),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: SingleChildScrollView(
          child: Column(
            children: [

              inputField("Name", name),
              inputField("Date of Birth", dob),
              inputField("Place", place),
              inputField("Aadhar Number", aadharNumber),
              inputField("Experience", experience),
              inputField("Phone Number", phoneNumber),
              inputField("Email", email),
              inputField("Subject", subject),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: submitForm,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor: Colors.blue,
                  ),
                  child: const Text(
                    "Add Staff",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              )

            ],
          ),
        ),
      ),
    );
  }

  Widget inputField(
      String label,
      TextEditingController controller,
      {bool obscure = false}) {

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),

      child: TextField(
        controller: controller,
        obscureText: obscure,

        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}