import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
class PostHomeWork extends StatefulWidget {
  const PostHomeWork({super.key});

  @override
  State<PostHomeWork> createState() => _PostHomeWorkState();
}

class _PostHomeWorkState extends State<PostHomeWork> {
  TextEditingController title =TextEditingController();
  TextEditingController description =TextEditingController();

  void postHomeWork() async
  {
    await FirebaseFirestore.instance.collection("homework").add({
      "title": title.text,
      "description": description.text,
      "file": 'file.png',
      "date": DateTime.now(),
      "postedBy": "staffId"
    });
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Home Work Posted Successfully"))
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF4F6F8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Post Home Work"),
        centerTitle: true,
      ),
      body:SingleChildScrollView(
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(16),
          child:Column(
            children: [
              TextField(
                  controller: TextEditingController(text: "Maths"),
                  readOnly: true,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    labelText: "Title",
                    hintText: "Enter Title",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  )
              ),
             SizedBox(height: 16),

              TextField(

                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  labelText: "Title",
                  hintText: "Enter Title",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
              )
              ),
              SizedBox(height: 16),
          TextField(
             maxLines:5,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                labelText: "Description",
                hintText: "Enter Description",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              )
          ),
              SizedBox(height: 16),

              Container(
                width: double.infinity,
                height:50,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0,3),
                    )
                  ],
                ),

                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    elevation: 0,
                    side: BorderSide.none,

                  ),

                  icon: Icon(Icons.upload_file),
                  label: Text("Upload File"),
                  onPressed: () async {

                    FilePickerResult? result =
                    await FilePicker.platform.pickFiles();

                    if (result != null) {
                      print(result.files.single.name);
                    }

                  },
                ),
              ),
              SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 50,

                child: ElevatedButton(
                  child: Text("Post",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold)),
                  onPressed: (){},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),

                )
                ),
              )
          ]
      )

          )
        )
      );

  }
}
