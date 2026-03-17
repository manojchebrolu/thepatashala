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
  Set<String> classes = {};
  String? selectedClass;
  List<String> sections = ['A', 'B', 'C'];
  String? selectedSection;
  int sectionNumber = 0;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    fetchClass();
  }

  Future fetchClass() async {
    var classData = await FirebaseFirestore.instance.collection("classes").get();
    setState(() {
      classes = classData.docs.map((doc) => doc["className"] as String).toSet();
    });
  }

  // Unified fetching logic
  Future<void> fetchStudentsData() async {
    if (selectedClass == null) return;

    setState(() => isLoading = true);

    Query query = FirebaseFirestore.instance.collection("students")
        .where("class", isEqualTo: selectedClass);

    if (selectedSection != null) {
      query = query.where("section", isEqualTo: selectedSection);
    }

    var studentData = await query.get();
    List<StudentModel> tempStudents = [];

    for (var doc in studentData.docs) {
      var data = doc.data() as Map<String, dynamic>;

      // Fetch Parent details
      var findParent = await FirebaseFirestore.instance
          .collection("parents")
          .doc(data["parentId"])
          .get();

      tempStudents.add(StudentModel(
        name: data["name"] ?? "Unknown",
        dob: data["dob"] ?? "",
        place: data["place"] ?? "",
        className: data["class"] ?? "",
        DOJ: data["DOJ"] ?? "",
        rollNumber: data["rollNumber"] ?? "",
        parentName: findParent.data()?["name"] ?? "N/A",
        parentPhone: findParent.data()?["phone"] ?? "N/A",
        parentEmail: findParent.data()?["email"] ?? "N/A",
        classTeacher: "",
      ));
    }

    setState(() {
      fetchStudents = tempStudents;
      isLoading = false;
    });
  }

  Future fetchSectionCount() async {
    var result = await FirebaseFirestore.instance
        .collection("classes")
        .where("className", isEqualTo: selectedClass)
        .count()
        .get();

    setState(() {
      sectionNumber = result.count!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text("Student Directory", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            const SizedBox(height: 10),
            classDropdown(),
            if (sectionNumber > 0) sectionDropdown(),

            // Info Summary Bar
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blueAccent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Class: ${selectedClass ?? 'None'}",
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueAccent)),
                  Text("Total: ${fetchStudents.length}",
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueAccent)),
                ],
              ),
            ),

            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: "Search by name...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Students List
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : fetchStudents.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                itemCount: fetchStudents.length,
                itemBuilder: (context, index) {
                  final student = fetchStudents[index];
                  return _buildStudentCard(student);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStudentCard(StudentModel student) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: Colors.blueAccent.withOpacity(0.2),
          child: const Icon(Icons.person, color: Colors.blueAccent),
        ),
        title: Text(student.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("Roll No: ${student.rollNumber}"),
        trailing: TextButton(
          onPressed: () => showStaffDetails(context, student),
          child: const Text("View Details"),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.group_off_outlined, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text("No students found", style: TextStyle(color: Colors.grey[600], fontSize: 16)),
        ],
      ),
    );
  }

  // --- Reusable Dropdown Components ---

  Widget classDropdown() {
    return DropdownButtonFormField<String>(
      value: selectedClass,
      decoration: _inputDecoration("Select Class"),
      items: classes.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
      onChanged: (value) {
        setState(() {
          selectedClass = value;
          selectedSection = null;
        });
        fetchSectionCount();
        fetchStudentsData();
      },
    );
  }

  Widget sectionDropdown() {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: DropdownButtonFormField<String>(
        value: selectedSection,
        decoration: _inputDecoration("Select Section"),
        items: sections.take(sectionNumber).map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
        onChanged: (value) {
          setState(() => selectedSection = value);
          fetchStudentsData();
        },
      ),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  // Keep your showStaffDetails and staffRow as they are, or wrap them in a similar modern theme.
  void showStaffDetails(BuildContext context, StudentModel s) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Student Details"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              _detailRow("Name", s.name),
              _detailRow("DOJ", s.DOJ),
              _detailRow("Parent", s.parentName),
              _detailRow("Phone", s.parentPhone),
              _detailRow("Place", s.place),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close"))
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("$label: ", style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}