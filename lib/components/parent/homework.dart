import 'package:flutter/material.dart';

class HomeWork extends StatefulWidget {
  const HomeWork({super.key});

  @override
  State<HomeWork> createState() => _HomeWorkState();
}

class _HomeWorkState extends State<HomeWork> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xffF4F6F8),

      /// ================= APP BAR =================
      appBar: AppBar(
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

        actions: [
          IconButton(
            icon: const Icon(
              Icons.logout,
              color: Colors.black,
            ),
            onPressed: () {},
          ),
        ],
      ),

      /// ================= BODY =================
      body: Padding(
        padding: const EdgeInsets.all(16),

        child: ListView(
          children: [

            homeworkCard(
              subject: "Mathematics",
              title: "Algebra Practice",
              description:
              "Solve questions from page 25 to 30 from the textbook.",
              file: "algebra_homework.pdf",
            ),

            const SizedBox(height: 14),

            homeworkCard(
              subject: "Science",
              title: "Plant Cell Diagram",
              description:
              "Draw and label a plant cell diagram in your notebook.",
              file: "science_notes.pdf",
            ),

            const SizedBox(height: 14),

            homeworkCard(
              subject: "English",
              title: "Essay Writing",
              description:
              "Write an essay about 'My Favorite Teacher'.",
              file: "essay_guidelines.pdf",
            ),

          ],
        ),
      ),
    );
  }

  /// ================= HOMEWORK CARD =================
  Widget homeworkCard({
    required String subject,
    required String title,
    required String description,
    required String file,
  }) {
    return Container(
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

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// SUBJECT
          Row(
            children: [
              const Icon(Icons.book, color: Colors.blue),
              const SizedBox(width: 8),
              Text(
                subject,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          /// TITLE
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          /// DESCRIPTION
          Text(
            description,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black54,
            ),
          ),

          const SizedBox(height: 12),

          /// FILE + BUTTON
          Row(
            children: [

              const Icon(Icons.attach_file, color: Colors.grey),

              Expanded(
                child: Text(
                  file,
                  style: const TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.download),
                label: const Text("Download"),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

            ],
          ),

        ],
      ),
    );
  }
}