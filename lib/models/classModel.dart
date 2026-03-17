class classModel
{
   String className;
   String section;
   String classTeacher;
  classModel({
     required this.className,
     required this.section,
     required this.classTeacher,

  });
  Map<String, dynamic> toMap() {
    return {
      "className": className,
      "section": section,
      "classTeacher": classTeacher,

    };
  }

  /// Convert Map → Object (from Firebase)
  factory classModel.fromMap(Map<String, dynamic> map) {
    return classModel(
      className: map["className"] ?? "",
      section: map["section"] ?? "",
      classTeacher: map["classTeacher"] ??""
    );
  }
}
