import 'package:flutter/material.dart';
//import 'package:provider/provider.dart';
import 'package:untitled/components/staff/postHomeWork.dart';
import 'package:untitled/components/staff/profile.dart';
import 'package:untitled/components/staff/timetable.dart';

import '../../provider/staffProvider.dart';
import '../admin/fetchStudent.dart';
import '../login.dart';
import '../parent/events.dart';
import 'attendence.dart';

class StaffHomeScreen extends StatefulWidget
{
  const StaffHomeScreen({super.key});
  @override
  State<StaffHomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<StaffHomeScreen> {

  void showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Logout"),
        content:
        const Text("Are you sure you want to logout?"),
        actions: [

          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Cancel"),
          ),

          ElevatedButton(
            onPressed: () {

              Navigator.pop(context);

              /// Navigate Login Page
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => const LoginPage(),
                ),
              );
            },
            child: const Text("Logout"),
          ),
        ],
      ),
    );
  }
  int currentTab = 0;

  /// ================= PAGES =================
  List<Widget> get pages => [
    homePage(context),
     AttendancePage(),
    Fetchstudent(),
    ResultPage(),
    const StaffProfile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F6F8),

      /// ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false, // ✅ removes back button


        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 40,
              width: 40,
              child: Image.asset(
                "lib/images/logo.jpeg",
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              "The Paatashala",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        /// ✅ LOGOUT BUTTON
        actions: [
          IconButton(
            icon: const Icon(
              Icons.logout,
              color: Colors.black,
            ),
            onPressed: () {
              showLogoutDialog(context);
            },
          ),
        ],
      ),

      /// ================= BODY =================
      body: pages[currentTab],

      /// ================= BOTTOM NAV =================
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: currentTab,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,

        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month),
              label: "Attendance"),
          BottomNavigationBarItem(
              icon: Icon(Icons.event),
              label: "Events"),
          BottomNavigationBarItem(
              icon: Icon(Icons.assignment_turned_in),
              label: "Results"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Profile"),
        ],

        onTap: (index) {
          setState(() {
            currentTab = index;
          });
        },
      ),
    );
  }

  /// =====================================================
  /// ================= HOME PAGE =========================
  /// =====================================================
  Widget homePage(BuildContext context) {
    //final user = context.watch<StaffProvider>().user;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          greetingCard(),

          const SizedBox(height: 25),

          const Text(
            "ESSENTIALS",
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black54),
          ),

          const SizedBox(height: 12),

          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.2,
            children: [
              dashboardCard(
                  "My Students", "234", Colors.blue),
              dashboardCard(
                  "Present Today", "67", Colors.green),
             ],
          ),

          const SizedBox(height: 25),

          const Text(
            "ANNOUNCEMENTS",
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black54
            ),
          ),

          const SizedBox(height: 12),
          Row(
            children: [

              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const Events()),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: Offset(0,3),
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        const Icon(Icons.calendar_month,
                            color: Colors.blue),
                        const SizedBox(height: 10),
                        const Text(
                          "Events",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => PostHomeWork()),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: Offset(0,3),
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        const Icon(Icons.work_outline,
                            color: Colors.blue),
                        const SizedBox(height: 10),
                        const Text(
                          "Homework",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            ],
          )

        ],
      ),
    );
  }

  /// ================= GREETING CARD =================
  Widget greetingCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xff4A90E2), Color(0xff357ABD)],
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Hi manoj 👋",
            style: const TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Text(
            "Welcome back to The Paatashala",
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  /// ================= DASHBOARD CARD =================
  Widget dashboardCard(
      String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Icon(Icons.analytics,
              color: color, size: 28),

          const Spacer(),

          Text(
            value,
            style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: color),
          ),

          Text(
            title,
            style:
            const TextStyle(color: Colors.black54),
          ),
        ],
      ),
    );
  }

  /// ================= ANNOUNCEMENT CARD =================
  Widget announcementCard({
    required String title,
    required String description,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: Row(
        children: [

          const Icon(Icons.campaign,
              color: Colors.blue),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                      color: Colors.black54),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}