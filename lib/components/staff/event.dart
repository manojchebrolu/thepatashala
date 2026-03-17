import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class Events extends StatefulWidget {
  const Events({super.key});

  @override
  State<Events> createState() => _EventsState();
}

class _EventsState extends State<Events> {

  DateTime today = DateTime.now();

  /// Sample Events Data
  Map<DateTime, List<String>> events = {
    DateTime(2026, 2, 27): ["Science Fair"],
    DateTime(2026, 2, 28): ["Sports Day"],
    DateTime(2026, 3, 1): ["Annual Meeting"],
  };

  /// Get events of selected day
  List<String> getEventsForDay(DateTime day) {
    return events[DateTime(day.year, day.month, day.day)] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
       // ✅ removes back button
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

            },
          ),
        ],
      ),

      body: Column(
        children: [

          /// ================= CALENDAR =================
          TableCalendar(
            focusedDay: today,
            firstDay: DateTime(2020),
            lastDay: DateTime(2030),

            selectedDayPredicate: (day) {
              return isSameDay(today, day);
            },

            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                today = selectedDay;
              });
            },

            calendarStyle: const CalendarStyle(
              todayDecoration:
              BoxDecoration(color: Colors.blue, shape: BoxShape.circle),
              selectedDecoration:
              BoxDecoration(color: Colors.green, shape: BoxShape.circle),
            ),
          ),

          const SizedBox(height: 10),

          /// ================= EVENTS TITLE =================
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              "Events",
              style:
              TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          /// ================= EVENT LIST =================
          Expanded(
            child: ListView(
              children: getEventsForDay(today)
                  .map(
                    (event) => Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading:
                    const Icon(Icons.event, color: Colors.blue),
                    title: Text(event),
                  ),
                ),
              )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}