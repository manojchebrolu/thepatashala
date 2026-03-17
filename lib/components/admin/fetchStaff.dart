import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../../models/staffModel.dart';

class Fetchstaff extends StatefulWidget {
  const Fetchstaff({super.key});

  @override
  State<Fetchstaff> createState() => _FetchstaffState();
}

class _FetchstaffState extends State<Fetchstaff> {

  List<StaffModel> staff = [];

  @override
  void initState() {
    super.initState();
    fetchStaff();
  }

  Future<void> fetchStaff() async {

    List<StaffModel> s = [];

    var staffData =
    await FirebaseFirestore.instance.collection("staff").get();

    for (var doc in staffData.docs) {

      var data = doc.data();

      String className = "";

      /// fetch class using classId
      if (data["classId"] != null && data["classId"] != "") {

        var classDoc = await FirebaseFirestore.instance
            .collection("classes")
            .doc(data["classId"])
            .get();

        if (classDoc.exists) {
          className = classDoc["className"] ?? "";
        }
      }

      StaffModel staffModel = StaffModel(
        id: doc.id,
        name: data["name"] ?? "",
        dob: data["dob"] ?? "",
        place: data["place"] ?? "",
        experience: data["experience"] ?? "",
        phoneNumber: data["phoneNumber"] ?? "",
        email: data["email"] ?? "",
        subject: data["subject"] ?? "",
        classTeacher: className,
      );

      s.add(staffModel);
    }

    setState(() {
      staff = s;
    });
  }

  void showStaffDetails(BuildContext context, StaffModel s) {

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
                staffRow("Email", s.email),
                staffRow("Phone", s.phoneNumber),
                staffRow("Subject", s.subject),
                staffRow("Experience", s.experience),
                staffRow("Place", s.place),
                staffRow("Class", s.classTeacher),

                const SizedBox(height: 15),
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
      appBar: AppBar(title: const Text("Staff Details")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            SizedBox(
              width: double.infinity,
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search Staff",
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: staff.length,

                itemBuilder: (context, index) {

                  StaffModel staffModel = staff[index];

                  return Card(
                    child: Container(
                      padding: const EdgeInsets.all(10),

                      child: Row(
                        children: [

                          const Expanded(
                              child: Icon(Icons.person)
                          ),

                          Expanded(
                            child: Text(staffModel.name),
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: TextButton(
                              onPressed: () {
                                showStaffDetails(context, staffModel);
                              },
                              child: const Text("View Details"),
                            ),
                          )

                        ],
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}