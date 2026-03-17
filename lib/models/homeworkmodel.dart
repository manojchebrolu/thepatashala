class HomeworkModel {

  String subject;
  String title;
  String description;
  String file;

  HomeworkModel({
    required this.subject,
    required this.title,
    required this.description,
    required this.file,
  });

  /// Convert object → Map (for Firebase)
  Map<String, dynamic> toMap() {
    return {
      "subject": subject,
      "title": title,
      "description": description,
      "file": file,
    };
  }

  /// Convert Map → Object (from Firebase)
  factory HomeworkModel.fromMap(Map<String, dynamic> map) {
    return HomeworkModel(
      subject: map["subject"] ?? "",
      title: map["title"] ?? "",
      description: map["description"] ?? "",
      file: map["file"] ?? "",
    );
  }
}