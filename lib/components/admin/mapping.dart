import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:untitled/models/classModel.dart';
import 'package:untitled/models/staffModel.dart';

class StaffMapping extends StatefulWidget {
  const StaffMapping({super.key});

  @override
  State<StaffMapping> createState() => _StaffMappingState();
}

class _StaffMappingState extends State<StaffMapping> {

  List<classModel> classes = [];
  List<StaffModel> teachers = [];

  String? selectedTeacher;

  @override
  void initState() {
    super.initState();
    fetchClass();
  }

  /// Fetch all classes
  Future<void> fetchClass() async {

    var classData =
    await FirebaseFirestore.instance.collection("classes").get();

    List<classModel> fetchedClasses = classData.docs.map((doc) {

      var data = doc.data();

      return classModel(
        className: data["className"] ?? "",
        section: data["section"] ?? "",
        classTeacher: data["staffId"] ?? "",
      );

    }).toList();

    setState(() {
      classes = fetchedClasses;
    });
  }

  /// Fetch available teachers
  Future<void> fetchStaff() async {

    List<StaffModel> s = [];

    var response = await FirebaseFirestore.instance
        .collection("staff")
        .where("classId", isEqualTo: "")
        .get();

    for (var doc in response.docs) {

      var data = doc.data();

      StaffModel staffModel = StaffModel(
        id: doc.id,
        name: data["name"] ?? "",
        dob: data["dob"] ?? "",
        place: data["place"] ?? "",
        experience: data["experience"] ?? "",
        phoneNumber: data["phoneNumber"] ?? "",
        email: data["email"] ?? "",
        subject: data["subject"] ?? "",
        classTeacher: data["classTeacher"] ?? "",
      );

      s.add(staffModel);
    }

    setState(() {
      teachers = s;
    });
  }

  /// Teacher dropdown
  Widget teacherDropdown() {

    return DropdownButton<String>(
      value: selectedTeacher,
      hint: const Text("Select Teacher"),
      isExpanded: true,
      underline: const SizedBox(),

      items: teachers.map((teacher) {

        return DropdownMenuItem<String>(
          value: teacher.id,
          child: Text(teacher.name),
        );

      }).toList(),

      onChanged: (value) {

        setState(() {
          selectedTeacher = value;
        });

      },
    );
  }

  /// Dialog for assigning teacher
  void selectStaff(BuildContext context, classModel c) async {

    await fetchStaff();

    selectedTeacher = null;

    showDialog(
      context: context,
      builder: (_) {

        return AlertDialog(

          title: const Text("Select Staff"),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Text("Selected Class: ${c.className} ${c.section}"),

              const SizedBox(height: 10),

              teacherDropdown(),

              const SizedBox(height: 20),

              ElevatedButton(

                onPressed: () async {

                  if (selectedTeacher == null) return;

                  /// find class document
                  var snapshot = await FirebaseFirestore.instance
                      .collection("classes")
                      .where("className", isEqualTo: c.className)
                      .where("section", isEqualTo: c.section)
                      .get();

                  for (var doc in snapshot.docs) {

                    /// update class with teacher
                    await FirebaseFirestore.instance
                        .collection("classes")
                        .doc(doc.id)
                        .update({
                      "staffId": selectedTeacher
                    });

                    /// update teacher with class id
                    await FirebaseFirestore.instance
                        .collection("staff")
                        .doc(selectedTeacher)
                        .update({
                      "classId": doc.id
                    });
                  }

                  Navigator.pop(context);

                  fetchClass();
                },

                child: const Text("Assign Teacher"),
              )

            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Classes"),
        centerTitle: true,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: classes.length,

        itemBuilder: (context, index) {

          classModel c = classes[index];

          return Card(
            elevation: 6,
            margin: const EdgeInsets.only(bottom: 16),

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),

            child: Padding(
              padding: const EdgeInsets.all(16),

              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade100,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.school,
                      color: Colors.blue,
                      size: 30,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        Text(
                          "Class ${c.className} ${c.section}",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          "Teacher: ${c.classTeacher}",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[700],
                          ),
                        ),

                      ],
                    ),
                  ),

                  if (c.classTeacher != "")
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () {
                        selectStaff(context, c);
                      },
                      child: const Text("Change"),
                    )
                  else
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () {
                        selectStaff(context, c);
                      },
                      child: const Text("Assign"),
                    )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}