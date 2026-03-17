import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../models/studentModel.dart';
class AttendancePage extends StatefulWidget {
  @override
  _AttendancePageState createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  List<StudentModel> s=[];
  void initState() {
    super.initState();
    fetchStudent();
  }
  void fetchStudent() async {
    List<StudentModel> students = [];
    var studentData = await FirebaseFirestore.instance.collection("students").get();
    for (var doc in studentData.docs) {
      var data = doc.data();
      StudentModel studentModel = StudentModel(
        name: data["name"],
        dob: data["dob"],
        place: data["place"],
        className: data["className"],
        DOJ: data["DOJ"],
        rollNumber: data["rollNumber"],
        parentName: data["parentName"],
        parentPhone: data["parentPhone"],
        parentEmail: data["parentEmail"],
        classTeacher: data["classTeacher"],
      );
      students.add(studentModel);
    }

    }




  Map<int, String> attendance = {};

  int present = 0;
  int absent = 0;
  int leave = 0;

  void updateAttendance(int index, String status) {

    setState(() {

      attendance[index] = status;

      present = attendance.values.where((e) => e == "P").length;
      absent = attendance.values.where((e) => e == "A").length;
      leave = attendance.values.where((e) => e == "L").length;

    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container (
        color: Color(0XFFF5F6FA),
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 50,
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
               color: Colors.white,

                borderRadius: BorderRadius.circular(8),
              ),
              child:Text("Class 2",style: TextStyle(fontSize: 18),)
            ),
            /// Attendance Count
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            blurRadius: 5,
                            offset: Offset(0, 3),
                          ),
                        ],
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Column(
                        children: [
                          Text("Present"),
                          Text(
                            "$present",
                            style: TextStyle(color: Colors.green, fontSize: 18),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(width: 10),
                  /// Absent
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            blurRadius: 5,
                            offset: Offset(0, 3),
                          ),
                        ],
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Column(
                        children: [
                          Text("Absent"),
                          Text(
                            "$absent",
                            style: TextStyle(color: Colors.red, fontSize: 18),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(width: 10),

                  /// Leave
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            blurRadius: 5,
                            offset: Offset(0, 3),
                          ),
                        ],
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Column(
                        children: [
                          Text("Leave"),
                          Text(
                            "$leave",
                            style: TextStyle(color: Colors.orange, fontSize: 18),
                          ),
                        ],
                      ),
                    ),
                  ),

                ],
              ),
            ),

            /// Student List
            Expanded(
              child: ListView.builder(
                itemCount: s.length,

                itemBuilder: (context, index) {

                  StudentModel student = s[index];

                  return Card(
                    color: Colors.white,
                    margin: EdgeInsets.all(8),

                    child: Padding(
                      padding: EdgeInsets.all(10),

                      child: Row(
                        children: [

                          /// Student Info
                          Expanded(
                            flex: 6,
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [

                                Text(
                                  student.name,
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold),
                                ),

                                Text(
                                    "Grade: ${student.className} | Roll: ${student.rollNumber}"),

                              ],
                            ),
                          ),

                          /// Present
                          Row(
                            children: [
                              Radio(
                                value: "P",
                                groupValue: attendance[index],
                                onChanged: (value) {
                                  updateAttendance(index, "P");
                                },
                              ),
                              Text("P"),
                            ],
                          ),

                          /// Absent
                          Row(
                            children: [
                              Radio(
                                value: "A",
                                groupValue: attendance[index],
                                onChanged: (value) {
                                  updateAttendance(index, "A");
                                },
                              ),
                              Text("A"),
                            ],
                          ),
                          /// Leave
                          Row(
                            children: [
                              Radio(
                                value: "L",
                                groupValue: attendance[index],
                                onChanged: (value) {
                                  updateAttendance(index, "L");
                                },
                              ),
                              Text("L"),
                            ],
                          ),

                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(
              height:50,
              width: double.infinity,
              child: ElevatedButton(
                child:Text("save attendence"),
                onPressed: (){},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.blue,
                )
              ),
            )

          ],
        ),
      ),
    );
  }
}