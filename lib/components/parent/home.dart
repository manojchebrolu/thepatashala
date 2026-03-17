import 'package:flutter/material.dart';
import 'package:untitled/components/parent/profile.dart';
import 'package:untitled/components/parent/results.dart';

import '../login.dart';
import '../staff/event.dart';
import 'attendence.dart';
import 'homework.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
  int currentTab=0;
  List<Widget>  get pages=> [
    home(),
    Attendence(),
    Events(),
    ResultPage(),
    Profile()
];

  Widget home()
  {
    return Scaffold(
        backgroundColor: const Color(0xffF4F6F8),
      body:SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Greeting Card
            greetingCard(),
            const SizedBox(height: 20),
            const Text(
              "ESSENTIALS",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black54),
            ),

            const SizedBox(height: 12),

            /// Essentials Grid
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.3,
              children: [
                dashboardCard(
                    "Attendance",
                    "94.07 %",
                    Icons.calendar_month,
                    Colors.green.shade100),

                dashboardCard(
                    "Fee Payments",
                    "0.00",
                    Icons.account_balance_wallet,
                    Colors.red.shade100),


              ],
            ),

            const SizedBox(height: 20),

            const Text(
              "Announcement",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black54),
            ),
            SizedBox(height: 10,),
            Row(
              children: [

                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const Events()),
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
                      child: const Column(
                        children: [
                          Icon(Icons.calendar_month, color: Colors.blue),
                          SizedBox(height: 10),
                          Text(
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
                        MaterialPageRoute(builder: (_) => const HomeWork()),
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
                      child: const Column(
                        children: [
                          Icon(Icons.work_outline, color: Colors.blue),
                          SizedBox(height: 10),
                          Text(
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
      )
    );

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false, // ✅ removes back button
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,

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
    body: pages[currentTab],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentTab,
        type: BottomNavigationBarType.fixed,

        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month_outlined), label: "Attedence"),
          BottomNavigationBarItem(
              icon: Icon(Icons.event), label: "Event"),
          BottomNavigationBarItem(
              icon: Icon(Icons.assignment_turned_in), label: "Results"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: "Profile"),

        ],

        onTap: (index) {
          setState(() {
           currentTab = index;
          });
        },
      ),

    );
  }

  /// ================= GREETING CARD =================
  Widget greetingCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Hi Manoj Chebrolu,",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
              Text("34°C")
            ],
          ),
          SizedBox(height: 6),
          Text(
              "Good Afternoon, Friday, 27 February"),


        ],
      ),
    );
  }

  /// ================= DASHBOARD CARD =================
  Widget dashboardCard(
      String title,
      String value,
      IconData icon,
      Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 30),
          const Spacer(),
          Text(title,
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold)),
          Text(value,
              style: const TextStyle(
                  fontWeight: FontWeight.w600))
        ],
      ),
    );
  }

  /// ================= TOOL CARD =================
  Widget announcementCard({
    required String title,
    required String description,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Title
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          /// Description
          Text(
            description,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}