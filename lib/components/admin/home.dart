import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
//import 'package:provider/provider.dart';
import 'package:untitled/provider/staffProvider.dart';

import '../login.dart';
import 'addDetails.dart';
import 'feature.dart';
import 'fetchDetails.dart';
import 'mapping.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<AdminHomeScreen> {


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchCount();
    todayPresent();
  }

  void fetchCount() async {
    var c = await FirebaseFirestore.instance.collection("students").count().get();
    setState(() {
      totalCount=c.count!;
    });
  }
  void todayPresent() async{
    var c = await FirebaseFirestore.instance.collection("attendence").where("date",isEqualTo: DateTime.now())
        .where("status",isEqualTo: "present")
        .count().get();
    setState(() {
      presentToday=c.count!;
    });


  }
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
  int totalCount=0;
  int presentToday=0;

  /// ================= PAGES =================
  List<Widget> get pages => [
    homePage(context),
    const CreateUserPage(),
    const Fetchdetails(),
     StaffMapping(),
    const AdminEventFeePage(),
  ];

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      backgroundColor: const Color(0xffF4F6F8),

      /// ================= APP BAR =================
      appBar: AppBar(
        automaticallyImplyLeading: false, // ✅ removes back button
        backgroundColor: Colors.white,

        elevation: 0,
        centerTitle: true,

        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [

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
        currentIndex: currentTab,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,

        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.add_circle_outline_outlined),
              label: "Attendance"),
          BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: "search"),
          BottomNavigationBarItem(
              icon: Icon(Icons.assignment_ind),
              label: "Mapping"),
          BottomNavigationBarItem(
              icon: Icon(Icons.extension_rounded),
              label: "features"),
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
                  "Total Students", totalCount, Colors.blue),
              dashboardCard(
                  "Present Today",presentToday, Colors.green),

            ],
          ),

          const SizedBox(height: 25),

          const Text(
            "ANNOUNCEMENTS",
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black54),
          ),

          const SizedBox(height: 12),

          announcementCard(
            title: "Technical Fest",
            description:
            "Technical fest starts next week.",
          ),

          announcementCard(
            title: "Fee Reminder",
            description:
            "Last date for fee payment is March 5.",
          ),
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
            "Hi  👋",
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
      String title, int value, Color color) {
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
            "$value",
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