import 'package:flutter/material.dart';

class StaffProfile extends StatelessWidget {
  const StaffProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F6F8),

      appBar: AppBar(
        automaticallyImplyLeading: false, // ✅ removes back button
        backgroundColor: Colors.white,
        title: const Text("Staff Profile"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// ================= HEADER =================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xff4A90E2),
                    Color(0xff357ABD),
                  ],
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                children: [

                  CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person,
                        size: 50,
                        color: Colors.blue),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Mrs. Kavitha Devi",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),

                  Text(
                    "Staff ID : STF102 | Mathematics Teacher",
                    style:
                    TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// ================= PERSONAL INFO =================
            sectionTitle("Personal Information"),

            infoCard(Icons.email,
                "Email", "kavitha@gmail.com"),

            infoCard(Icons.phone,
                "Phone", "+91 9876543210"),

            infoCard(Icons.home,
                "Address", "Visakhapatnam"),

            const SizedBox(height: 20),

            /// ================= PROFESSIONAL INFO =================
            sectionTitle("Professional Information"),

            infoCard(Icons.school,
                "Department", "Mathematics"),

            infoCard(Icons.workspace_premium,
                "Qualification", "M.Sc, B.Ed"),

            infoCard(Icons.timeline,
                "Experience", "8 Years"),

            const SizedBox(height: 25),

            /// ================= ACTIONS =================
            actionCard(
              Icons.lock,
              "Change Password",
              Colors.orange,
                  () {},
            ),

            actionCard(
              Icons.logout,
              "Logout",
              Colors.red,
                  () {
                logoutDialog(context);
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
              fontSize: 17,
              fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  /// ================= INFO CARD =================
  Widget infoCard(
      IconData icon,
      String title,
      String value) {
    return Card(
      elevation: 3,
      margin:
      const EdgeInsets.symmetric(vertical: 6),
      shape:
      RoundedRectangleBorder(
          borderRadius:
          BorderRadius.circular(15)),
      child: ListTile(
        leading:
        Icon(icon, color: Colors.blue),
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }

  /// ================= ACTION CARD =================
  Widget actionCard(
      IconData icon,
      String title,
      Color color,
      VoidCallback onTap) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title),
        trailing: const Icon(
            Icons.arrow_forward_ios,
            size: 16),
        onTap: onTap,
      ),
    );
  }

  /// ================= LOGOUT =================
  void logoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Logout"),
        content: const Text(
            "Do you want to logout?"),
        actions: [
          TextButton(
            onPressed:
                () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Logout"),
          )
        ],
      ),
    );
  }
}