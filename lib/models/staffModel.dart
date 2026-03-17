class StaffModel {
 String id;
 String name;
 String dob;
 String place;

 String experience;
 String phoneNumber;
 String email;
 String subject;
 String classTeacher;

  StaffModel({
    required this.id,
   required this.name,
    required this.dob,
    required this.place,

    required this.experience,
    required this.phoneNumber,
    required this.email,
    required this.subject,
    required this.classTeacher,
  });

  /// Convert object → Map (for Firebase)
  Map<String, dynamic> toMap() {
    return {
      "id":id,
      "name": name,
      "dob": dob,
      "place": place,
      "experience": experience,
      "phoneNumber": phoneNumber,
      "email": email,
      "subject": subject,
      "classTeacher": classTeacher,
    };
  }

  /// Convert Map → Object (from Firebase)
  factory StaffModel.fromMap(Map<String, dynamic> map) {
    return StaffModel(
      id: map["id"] ?? "",
      name: map["name"] ?? "",
      dob: map["dob"] ?? "",
      place: map["place"] ?? "",
      experience: map["experience"] ?? "",
      phoneNumber: map["phoneNumber"] ?? "",
      email: map["email"] ?? "",
      subject: map["subject"] ?? "",
      classTeacher: map["classTeacher"] ?? "",
    );
  }
}