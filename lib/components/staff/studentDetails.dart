import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../models/studentModel.dart';

class Fetchstudent extends StatefulWidget {
  const Fetchstudent({super.key});

  @override
  State<Fetchstudent> createState() => _FetchstudentState();
}

class _FetchstudentState extends State<Fetchstudent> {
  List<StudentModel> fetchStudents = [];

  void initState() {
    super.initState();
    Fetchstudent(); // runs when page starts
  }
  void Fetchstudent()
  async {
    List<StudentModel> students=[];
    var studentData=await FirebaseFirestore.instance.collection("students").get();
    for (var doc in studentData.docs)
    {
      var data=doc.data();
      int parentId=data["parentId"];
      var findParent=await FirebaseFirestore.instance.collection("parents").where("parentId",isEqualTo: parentId).get();
      String parentName=findParent.docs.first.data()["name"];
      String parentPhone=findParent.docs.first.data()["phone"];
      String parentEmail=findParent.docs.first.data()["email"];

      var className=await FirebaseFirestore.instance.collection("classes").where("class",isEqualTo: data["class"]).get();

      StudentModel studentModel=StudentModel(
        name: data["name"],
        dob: data["dob"],
        place: data["place"],
        className: data["class"],
        DOJ: data["DOJ"],
        rollNumber: data["rollNumber"],
        parentName: parentName,
        parentPhone: parentPhone,
        parentEmail: parentEmail,
        classTeacher: className.docs.first["classTeacher"],
      );
      students.add(studentModel);

    }
    setState(() {
      fetchStudents=students;
    });


  }
  void showStaffDetails(BuildContext context, StudentModel s) {

    showDialog(
      context: context,
      builder: (context) {

        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),

          child: Container(
            padding: const EdgeInsets.all(20),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                /// Title
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Staff Details",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    )
                  ],
                ),

                const Divider(),

                const SizedBox(height: 10),

                staffRow("Name", s.name),
                staffRow("date of joining", s.DOJ),
                staffRow("Parent Name", s.parentName),
                staffRow("Parent Phone", s.parentPhone),
                staffRow("Parent Email", s.parentEmail),
                staffRow("Class", s.className),
                staffRow("Class Teacher", s.classTeacher),
                staffRow("Place", s.place),

                SizedBox(height: 15),

              ],
            ),
          ),
        );
      },
    );
  }
  Widget staffRow(String label, String value) {

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),

      child: Row(
        children: [

          Text(
            "$label : ",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          Expanded(
            child: Text(value),
          )

        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF4F6F8),


      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(

          children: [

            /// Top Row
            Row(
              children: [

                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        "Class 8",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 10),

                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        "Total Students: 3",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ),

              ],
            ),

            SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child:TextField(
                decoration: InputDecoration(
                  hintText: "Search Student",
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),

              ) ,
            ),
            SizedBox(
              height: 10,
            ),
            Expanded(
                child: ListView.builder(
                  itemCount: fetchStudents.length,
                  itemBuilder: (context,index){
                    StudentModel studentUser=fetchStudents[index];
                    return Card(
                        child: Container(
                            padding: EdgeInsets.all(10),
                            child:Row(
                              children: [
                                Expanded(child: Icon(Icons.person)),
                                Expanded(
                                  child: Text(studentUser.name),
                                ),
                                SizedBox(width: 10,),
                                Expanded(
                                  child: TextButton(onPressed: (){


                                  }, child: Text("view Details")),
                                )

                              ],
                            )
                        )
                    );
                  },

                )
            )

          ],
        ),
      ),
    );
  }
}
