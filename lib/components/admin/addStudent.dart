import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Addstudent extends StatefulWidget {
  const Addstudent({super.key});

  @override
  State<Addstudent> createState() => _AddstudentState();
}

class _AddstudentState extends State<Addstudent> {

  /// Controllers
  TextEditingController name = TextEditingController();
  TextEditingController dob = TextEditingController();
  TextEditingController place = TextEditingController();
  TextEditingController aadharNumber = TextEditingController();
  TextEditingController DOJ = TextEditingController();

  TextEditingController parentName = TextEditingController();
  TextEditingController parentPhone = TextEditingController();
  TextEditingController parentEmail = TextEditingController();
  TextEditingController parentAadhar = TextEditingController();
  TextEditingController relation = TextEditingController();

  /// Class + Section
  Set<String> classes = {};
  String? selectedClass;

  List<String> sections = ['A', 'B', 'C'];
  String? selectedSection;

  int sectionNumber = 0;

  @override
  void initState() {
    super.initState();
    fetchClass();
  }

  /// Fetch classes
  Future fetchClass() async {

    Set<String> temp = {};

    var classData =
    await FirebaseFirestore.instance.collection("classes").get();

    for (var doc in classData.docs) {
      temp.add(doc["className"]);
    }

    setState(() {
      classes = temp;
    });
  }

  /// Fetch section count
  Future fetchSection() async {

    var result = await FirebaseFirestore.instance
        .collection("classes")
        .where("className", isEqualTo: selectedClass)
        .count()
        .get();

    setState(() {
      sectionNumber = result.count!;
    });
  }

  /// Submit Form
  Future submitForm() async {

    try {

      /// Create parent document
      DocumentReference parentRef =
      await FirebaseFirestore.instance.collection("parents").add({
        "name": parentName.text.trim(),
        "phone": parentPhone.text.trim(),
        "email": parentEmail.text.trim(),
        "aadharNumber": parentAadhar.text.trim(),
        "relation": relation.text.trim(),
      });

      /// Create parent login
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: parentEmail.text.trim(),
        password: "password",
      );

      await FirebaseFirestore.instance.collection("users").add({
        "email": parentEmail.text.trim(),
        "role":"parent"
      });

      String parentId = parentRef.id;

      /// Create student
      await FirebaseFirestore.instance.collection("students").add({
        "name": name.text.trim(),
        "dob": dob.text.trim(),
        "place": place.text.trim(),
        "aadharNumber": aadharNumber.text.trim(),
        "class": selectedClass,
        "section": selectedSection,
        "DOJ": DOJ.text.trim(),
        "parentId": parentId
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Student Added Successfully")),
      );

      Navigator.pop(context);

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Student"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            inputField("Student Name", name),
            inputField("Date of Birth", dob),
            inputField("Place", place),
            inputField("Aadhar Number", aadharNumber),

            classDropdown(),

            if (sectionNumber > 0)
              sectionDropdown(),

            inputField("Date of Joining", DOJ),

            const SizedBox(height: 10),

            const Text(
              "Parent Details",
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ),

            inputField("Parent Name", parentName),
            inputField("Parent Phone", parentPhone),
            inputField("Parent Email", parentEmail),
            inputField("Parent Aadhar Number", parentAadhar),
            inputField("Relation", relation),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: submitForm,
                child: const Text("Add Student"),
              ),
            )

          ],
        ),
      ),
    );
  }

  /// TextField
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
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  /// Class Dropdown
  Widget classDropdown() {

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),

      child: DropdownButtonFormField<String>(

        value: selectedClass,

        decoration: InputDecoration(
          labelText: "Class",
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),

        items: classes.map((item) {
          return DropdownMenuItem(
            value: item,
            child: Text(item),
          );
        }).toList(),

        onChanged: (value) {

          setState(() {
            selectedClass = value;
            selectedSection = null;
          });

          fetchSection();
        },
      ),
    );
  }

  /// Section Dropdown
  Widget sectionDropdown() {

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),

      child: DropdownButtonFormField<String>(

        value: selectedSection,

        decoration: InputDecoration(
          labelText: "Section",
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),

        items: sections
            .take(sectionNumber)
            .map((item) {
          return DropdownMenuItem(
            value: item,
            child: Text(item),
          );
        }).toList(),

        onChanged: (value) {
          setState(() {
            selectedSection = value;
          });
        },
      ),
    );
  }
}