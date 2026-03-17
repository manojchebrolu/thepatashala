import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F6F8),

      appBar: AppBar(
        automaticallyImplyLeading: false, // ✅ removes back button
        backgroundColor: Colors.white,
        title: const Text("Profile"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [

            /// ================= PROFILE HEADER =================
            const CircleAvatar(
              radius: 45,
              backgroundColor: Colors.blue,
              child: Icon(Icons.person,
                  size: 50, color: Colors.white),
            ),

            const SizedBox(height: 10),

            const Text(
              "Mr. Ramesh Kumar",
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ),

            const Text(
              "Parent",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            /// ================= PARENT DETAILS =================
            sectionTitle("Parent Details"),

            profileTile(Icons.person, "Name",
                "Mr. Ramesh Kumar"),

            profileTile(Icons.email, "Email",
                "ramesh@gmail.com"),

            profileTile(Icons.phone, "Phone",
                "+91 9876543210"),

            const SizedBox(height: 15),

            /// ================= CHILD DETAILS =================
            sectionTitle("Child Details"),

            profileTile(Icons.school,
                "Student Name", "Manoj"),

            profileTile(
                Icons.class_,
                "Class",
                "10th - A"),

            profileTile(
                Icons.confirmation_number,
                "Roll No",
                "23"),

            const SizedBox(height: 20),

            /// ================= CHANGE PASSWORD =================
            actionTile(
              Icons.lock,
              "Change Password",
              Colors.orange,
                  () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) =>
                      const ChangePasswordPage()),
                );
              },
            ),

            const SizedBox(height: 10),

            /// ================= LOGOUT =================
            actionTile(
              Icons.logout,
              "Logout",
              Colors.red,
                  () {
                showLogoutDialog(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  /// ================= SECTION TITLE =================
  Widget sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding:
        const EdgeInsets.symmetric(vertical: 8),
        child: Text(
          title,
          style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  /// ================= PROFILE TILE =================
  Widget profileTile(
      IconData icon, String title, String value) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }

  /// ================= ACTION TILE =================
  Widget actionTile(
      IconData icon,
      String title,
      Color color,
      VoidCallback onTap) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title),
        trailing:
        const Icon(Icons.arrow_forward_ios,
            size: 16),
        onTap: onTap,
      ),
    );
  }

  /// ================= LOGOUT DIALOG =================
  void showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Logout"),
        content:
        const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
              onPressed: () =>
                  Navigator.pop(context),
              child: const Text("Cancel")),
          ElevatedButton(
              onPressed: () {
                Navigator.pop(context);

                /// Navigate Login Screen
              },
              child: const Text("Logout"))
        ],
      ),
    );
  }
}

/// ================= CHANGE PASSWORD PAGE =================
class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
      AppBar(title: const Text("Change Password")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            TextField(
              decoration:
              InputDecoration(labelText: "Old Password"),
            ),
            TextField(
              decoration:
              InputDecoration(labelText: "New Password"),
            ),
            TextField(
              decoration:
              InputDecoration(
                  labelText: "Confirm Password"),
            ),
          ],
        ),
      ),
    );
  }
}