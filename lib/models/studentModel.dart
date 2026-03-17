class StudentModel {

  String name;
  String dob;
  String place;
  String className;
  String DOJ;
  String rollNumber;
  String parentName;
  String parentPhone;
  String parentEmail;
  String classTeacher;

  StudentModel({
    required this.name,
    required this.dob,
    required this.place,
    required this.className,
    required this.DOJ,
    required this.parentName,
    required this.parentPhone,
    required this.parentEmail,
    required this.classTeacher,
    required this.rollNumber
  });

  /// Convert object → Map (for Firebase)
  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "dob": dob,
      "place": place,
      "className": className,
      "DOJ": DOJ,
      "parentName": parentName,
      "parentPhone": parentPhone,
      "parentEmail": parentEmail,
      "classTeacher": classTeacher,
      "rollNumber": rollNumber
    };
  }

  /// Convert Map → Object (from Firebase)
  factory StudentModel.fromMap(Map<String, dynamic> map) {
    return StudentModel(
      name: map["name"] ?? "",
      dob: map["dob"] ?? "",
      place: map["place"] ?? "",
      className: map["className"] ?? "",
      DOJ: map["DOJ"] ?? "",
      parentName: map["parentName"] ?? "",
      parentPhone: map["parentPhone"] ?? "",
      parentEmail: map["parentEmail"] ?? "",
      classTeacher: map["classTeacher"] ?? "",
      rollNumber: map["rollNumber"] ?? "",
    );
  }
}