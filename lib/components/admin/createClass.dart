import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class CreateClass extends StatefulWidget {
  const CreateClass({super.key});

  @override
  State<CreateClass> createState() => _CreateClassState();
}

class _CreateClassState extends State<CreateClass> {
  TextEditingController className = TextEditingController();
  TextEditingController section =TextEditingController();
  void submitForm() async {
    await FirebaseFirestore.instance.collection("classes").add({
      "className": className.text.trim(),
      "section": section.text.trim(),
      "staffId":""
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Class Added Successfully")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F6F8),
      body:Padding(padding: EdgeInsets.all(16),
          child: Column(

            children: [
              SizedBox(height: 30,),
              Text("Create a new class",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              inputField("Class Name", className),
              inputField("Section", section),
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
      )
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
