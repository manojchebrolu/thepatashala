import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';


import '../../models/feeModel.dart';

class Fetchfee extends StatefulWidget {
  const Fetchfee({super.key});

  @override
  State<Fetchfee> createState() => _FetchfeeState();
}

class _FetchfeeState extends State<Fetchfee> {

  List<feeModel> feeDetails = [];

  @override
  void initState() {
    super.initState();
    fetchFee(); // run when page loads
  }

  Future fetchFee() async {

    List<feeModel> fees = [];

    var feeDetail =
    await FirebaseFirestore.instance.collection("fees").get();

    for (var doc in feeDetail.docs) {

      var data = doc.data();

      String studentId = data["studentId"];

      /// fetch student details
      var studentDoc = await FirebaseFirestore.instance
          .collection("students")
          .doc(studentId)
          .get();

      String studentName = studentDoc["name"];
      String className = studentDoc["class"];

      feeModel feemodel = feeModel(
        id: studentId,
        name: studentName,
        className: className,
        totalFee: data["totalFee"],
        paidAmount: data["paidAmount"],
        balance: data["balance"],
        lastTransaction: data["lastTransaction"],
      );

      fees.add(feemodel);
    }

    setState(() {
      feeDetails = fees;
    });
  }

  String selectedClass = "Class 1";

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Fee Details"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            /// Dropdown
            Container(
              width: double.infinity,
              height: 50,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(),
                borderRadius: BorderRadius.circular(8),
              ),

              child: DropdownButton(
                value: selectedClass,
                isExpanded: true,
                underline: const SizedBox(),
                items: const [
                  DropdownMenuItem(
                      value: "Class 1",
                      child: Text("Class 1")),
                  DropdownMenuItem(
                      value: "Class 2",
                      child: Text("Class 2")),
                  DropdownMenuItem(
                      value: "Class 3",
                      child: Text("Class 3")),
                ],
                onChanged: (value) {
                  setState(() {
                    selectedClass = value!;
                  });
                },
              ),
            ),

            const SizedBox(height: 10),

            /// Top Info Row
            Row(
              children: [

                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        selectedClass,
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        "Total Students: ${feeDetails.length}",
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// Search Field
            TextField(
              decoration: InputDecoration(
                hintText: "Search Student",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 10),

            /// Student List
            Expanded(
              child: ListView.builder(
                itemCount: feeDetails.length,
                itemBuilder: (context, index) {

                  feeModel fee = feeDetails[index];

                  return Card(
                    child: Container(
                      padding: const EdgeInsets.all(10),

                      child: Row(
                        children: [

                          const Expanded(
                              child: Icon(Icons.person)),

                          Expanded(
                            flex: 3,
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [

                                Text(
                                  fee.name,
                                  style: const TextStyle(
                                      fontWeight:
                                      FontWeight.bold),
                                ),

                                Text(
                                    "Class: ${fee.className}"),

                              ],
                            ),
                          ),

                          Expanded(
                            child: TextButton(
                              onPressed: () {

                                showDialog(
                                  context: context,
                                  builder: (context) {

                                    return AlertDialog(
                                      title: Text(fee.name),

                                      content: Column(
                                        mainAxisSize:
                                        MainAxisSize.min,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [

                                          Text(
                                              "Total Fee: ${fee.totalFee}"),
                                          Text(
                                              "Paid Amount: ${fee.paidAmount}"),
                                          Text(
                                              "Balance: ${fee.balance}"),
                                          Text(
                                              "Last Transaction: ${fee.lastTransaction}"),

                                        ],
                                      ),

                                      actions: [

                                        TextButton(
                                          onPressed: () {
                                            Navigator.pop(
                                                context);
                                          },
                                          child: const Text(
                                              "Close"),
                                        )

                                      ],
                                    );
                                  },
                                );
                              },
                              child:
                              const Text("View Details"),
                            ),
                          )

                        ],
                      ),
                    ),
                  );
                },
              ),
            )

          ],
        ),
      ),
    );
  }
}