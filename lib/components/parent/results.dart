import 'package:flutter/material.dart';

class ResultPage extends StatefulWidget {
  const ResultPage({super.key});

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {

  /// ================= RESULT DATA =================
  final Map<String, List<Map<String, String>>> results = {
    "Mathematics": [
      {"title": "Unit Test 1", "marks": "18 / 20"},
      {"title": "Unit Test 2", "marks": "17 / 20"},
      {"title": "Assignment", "marks": "10 / 10"},
      {"title": "Quiz", "marks": "5 / 5"},
      {"title": "Attendance", "marks": "5 / 5"},
    ],

    "Science": [
      {"title": "Unit Test 1", "marks": "16 / 20"},
      {"title": "Assignment", "marks": "9 / 10"},
    ],

    "English": [
      {"title": "Unit Test", "marks": "19 / 20"},
      {"title": "Project", "marks": "10 / 10"},
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        automaticallyImplyLeading: false, // ✅ removes back button
        backgroundColor: Colors.white,
        title: const Text("Student Result"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: ListView(
          children: [

            /// ================= STUDENT INFO =================
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)),
              child: const ListTile(
                leading: CircleAvatar(
                  child: Icon(Icons.person),
                ),
                title: Text(
                  "Manoj Chebrolu",
                  style:
                  TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("Class 10 - Section A"),
              ),
            ),

            const SizedBox(height: 10),

            /// ================= SUBJECT LIST =================
            ...results.keys.map(
                  (subject) => subjectCard(subject),
            ),
          ],
        ),
      ),
    );
  }

  /// ================= SUBJECT EXPANSION =================
  Widget subjectCard(String subject) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape:
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ExpansionTile(
        title: Text(
          subject,
          style: const TextStyle(
              fontWeight: FontWeight.bold),
        ),

        children: results[subject]!
            .map((exam) => resultRow(
          exam["title"]!,
          exam["marks"]!,
        ))
            .toList(),
      ),
    );
  }

  /// ================= RESULT ROW =================
  Widget resultRow(String title, String marks) {
    return Column(
      children: [
        ListTile(
          title: Text(title),
          trailing: Text(
            marks,
            style: const TextStyle(
                fontWeight: FontWeight.bold),
          ),
        ),
        const Divider(height: 1),
      ],
    );
  }
}