import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:untitled/models/staffModel.dart';
import '../provider/staffProvider.dart';

class Authservices {

  Future<void> setStaff(context, String email) async {

    var staff = await FirebaseFirestore.instance
        .collection("staff")
        .where("email", isEqualTo: email)
        .get();

    if (staff.docs.isEmpty) return;

    var doc = staff.docs.first;
    var s = doc.data();

    String className = "Not Assigned";

    if (s["classId"] != "") {

      var response = await FirebaseFirestore.instance
          .collection("classes")
          .doc(s["classId"])
          .get();

      className = response.data()?["className"] ?? "Not Assigned";
    }

    StaffModel staffModel = StaffModel(
      id: doc.id,
      name: s["name"],
      dob: s["dob"],
      place: s["place"],
      experience: s["experience"],
      phoneNumber: s["phoneNumber"],
      email: s["email"],
      subject: s["subject"],
      classTeacher: className,
    );

    context.read<StaffProvider>().setUser(staffModel);

    print("Staff loaded");
    print(staffModel.name);
  }
}