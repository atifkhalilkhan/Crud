import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:fluttermyapp/fetch/fetch.dart';

class AddDb extends StatefulWidget {
  const AddDb({super.key});

  @override
  State<AddDb> createState() => _AddDbState();
}

class _AddDbState extends State<AddDb> {
  TextEditingController NameController = TextEditingController();
  TextEditingController EmailController = TextEditingController();
  TextEditingController AgeController = TextEditingController();
  TextEditingController ContactController = TextEditingController();

  Future<void> SubmitData() async {
    await FirebaseFirestore.instance.collection("AddUsers").add({
      "Name": NameController.text,
      "Email": EmailController.text,
      "Age": AgeController.text,
      "Contact": ContactController.text,

    });
      Navigator.push(context, MaterialPageRoute(builder: (context) => FetchData()));

    NameController.clear();
    EmailController.clear();
    AgeController.clear();
    ContactController.clear();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Data Submitted Successfully")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Db"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Container(
        child: Column(
          children: [
            TextField(
              controller: NameController,
              decoration: InputDecoration(hintText: "Enter Your Name"),
            ),
            TextField(
              controller: EmailController,
              decoration: InputDecoration(hintText: "Enter Your email"),
            ),
            TextField(
              controller: AgeController,
              decoration: InputDecoration(hintText: "Enter Your Age"),
            ),
            TextField(
              controller: ContactController,
              decoration: InputDecoration(hintText: "Enter Your Contact"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                SubmitData();
              },
              child: Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}

class TextEditingController {
}
