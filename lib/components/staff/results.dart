import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ResultPage extends StatefulWidget {
  const ResultPage({super.key});

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {

  String? examType;
  String? subject;

  List<String> exams = ["Mid 1", "Mid 2", "Final"];
  List<String> subjects = [
    "Maths",
    "English",
    "Science",
    "Social",
    "Hindi"
  ];

  TextEditingController studentId = TextEditingController();
  TextEditingController marks = TextEditingController();

  bool loading = false;

  Future<void> saveResult() async {

    if (examType == null ||
        subject == null ||
        studentId.text.isEmpty ||
        marks.text.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Fill all fields")),
      );
      return;
    }

    setState(() {
      loading = true;
    });

    await FirebaseFirestore.instance.collection("results").add({
      "studentId": studentId.text.trim(),
      "examType": examType,
      "subject": subject,
      "marks": marks.text.trim(),
      "date": DateTime.now()
    });

    setState(() {
      loading = false;
    });

    studentId.clear();
    marks.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Result Saved")),
    );
  }

  Widget inputField(String label, TextEditingController controller) {

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),

      child: TextField(
        controller: controller,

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

  Widget dropdownField(
      String label,
      String? value,
      List<String> items,
      Function(String?) onChanged) {

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),

      child: DropdownButtonFormField<String>(
        value: value,

        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.grey.shade100,

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),

        items: items.map((item) {
          return DropdownMenuItem(
            value: item,
            child: Text(item),
          );
        }).toList(),

        onChanged: onChanged,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Post Exam Result"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            dropdownField(
                "Exam Type",
                examType,
                exams,
                    (value) {
                  setState(() {
                    examType = value;
                  });
                }
            ),

            dropdownField(
                "Subject",
                subject,
                subjects,
                    (value) {
                  setState(() {
                    subject = value;
                  });
                }
            ),

            inputField("Student ID", studentId),

            inputField("Marks", marks),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(

                onPressed: loading ? null : saveResult,

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                ),

                child: loading
                    ? const CircularProgressIndicator(
                  color: Colors.white,
                )
                    : const Text(
                  "Submit Result",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            )

          ],
        ),
      ),
    );
  }
}