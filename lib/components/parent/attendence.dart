import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:untitled/models/studentModel.dart';

class Attendence extends StatefulWidget {
  const Attendence({super.key});

  @override
  State<Attendence> createState() => _AttendenceState();
}

class _AttendenceState extends State<Attendence> {
  List<StudentModel> students=[];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchStudent();
  }
  Future<void> fetchStudent()
  async {
    List<StudentModel> s=[];
    var response=await FirebaseFirestore.instance.collection("students").get();
    for(var doc in response.docs)
      {
        var data=doc.data();
       StudentModel studentModel =StudentModel(name:data["name"] ,
           dob:data["dob"],
           place:data["place"],
           className: data["className"],
           DOJ: data["DOJ"],
           rollNumber: data["rollNumber"],
           parentName: data["parentName"],
           parentPhone: data["parentPhone"],
           parentEmail: data["parentEmail"],
           classTeacher: data["classTeacher"]
       );
       s.add(studentModel);

      }
  }

  /// ================= DATE LIST =================
  final List<String> dates = [
    "27 Feb 2026",
    "26 Feb 2026",
    "25 Feb 2026",
    "24 Feb 2026",
    "23 Feb 2026",
    "22 Feb 2026",
    "21 Feb 2026",
  ];

  /// ================= STATUS =================
  final List<String> status = [
    "Present",
    "Absent",
    "Leave",
    "Present",
    "Present",
    "Absent",
    "Present",
  ];

  /// ================= CALCULATIONS =================
  int get presentCount =>
      status.where((s) => s == "Present").length;

  int get totalClasses => status.length;

  double get percentage =>
      (presentCount / totalClasses) * 100;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        automaticallyImplyLeading: false, // ✅ removes back button
        backgroundColor: Colors.white,
        title: const Text("Student Attendance"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [

            /// ================= PERCENTAGE CARD =================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                "Total Percentage : ${percentage.toStringAsFixed(1)} %",
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 12),

            /// ================= SUMMARY =================
            Row(
              children: [
                Expanded(
                  child: summaryCard(
                      "No. of Present",
                      presentCount.toString(),
                      Colors.green),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: summaryCard(
                      "Total Classes",
                      totalClasses.toString(),
                      Colors.orange),
                ),
              ],
            ),

            const SizedBox(height: 15),

            /// ================= STUDENT INFO =================
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)),
              child: const ListTile(
                leading: CircleAvatar(
                  radius: 25,
                  child: Icon(Icons.person),
                ),
                title: Text(
                  "Manoj Chebrolu",
                  style: TextStyle(
                      fontWeight: FontWeight.bold),
                ),
                subtitle: Text("III B.Tech - IT"),
              ),
            ),

            const SizedBox(height: 10),

            /// ================= ATTENDANCE LIST =================
            Expanded(
              child: ListView.builder(
                itemCount: dates.length,
                itemBuilder: (context, index) {
                  return attendanceCard(index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ================= SUMMARY CARD =================
  Widget summaryCard(
      String title, String value, Color color) {
    return Card(
      elevation: 3,
      shape:
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Text(title,
                style:
                const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: color),
            ),
          ],
        ),
      ),
    );
  }

  /// ================= ATTENDANCE CARD =================
  Widget attendanceCard(int index) {

    Color statusColor;

    switch (status[index]) {
      case "Present":
        statusColor = Colors.green;
        break;
      case "Absent":
        statusColor = Colors.red;
        break;
      default:
        statusColor = Colors.orange;
    }

    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape:
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Text(
          dates[index],
          style: const TextStyle(
              fontWeight: FontWeight.w600),
        ),
        trailing: Container(
          padding:
          const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: statusColor.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            status[index],
            style: TextStyle(
              color: statusColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}