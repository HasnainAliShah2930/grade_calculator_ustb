import 'package:flutter/material.dart';

void main() {
  runApp(USTBGradeApp());
}

class USTBGradeApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: GradeHome(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class GradeHome extends StatefulWidget {
  @override
  _GradeHomeState createState() => _GradeHomeState();
}

class _GradeHomeState extends State<GradeHome> {
  TextEditingController marksController = TextEditingController();
  String result = "";
  String message = "";

  void calculateGrade() {
    int marks = int.tryParse(marksController.text) ?? 0;
    String grade;

    // 🔹 IF-ELSE
    if (marks >= 85) {
      grade = "A";
    } else if (marks >= 80) {
      grade = "A-";
    } else if (marks >= 75) {
      grade = "B+";
    } else if (marks >= 71) {
      grade = "B";
    } else if(marks >= 68) {
      grade = "B-";
    } else if (marks >= 64) {
    grade = "C+";}
    else if (marks >= 61) {
      grade = "C";
    }else  if  (marks >= 58) {
    grade = "C-";
    } else if (marks >= 55) {
      grade = "D+";
    }else  if  (marks >= 50) {
      grade = "D";
    }
    else  {
      grade = "F";
    }

    // 🔹 SWITCH
    switch (grade) {
      case "A":
        message = "Excellent 🎉";
        break;
      case "B":
        message = "Very Good 👍";
        break;
      case "C":
        message = "Good 🙂";
        break;
      case "D":
        message = "Pass 😐";
        break;
      case "F":
        message = "Fail ❌";
        break;
      default:
        message = "";
    }

    setState(() {
      result = "Grade: $grade";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Grade Checker"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: marksController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter Marks",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: calculateGrade,
              child: Text("Check Grade"),
            ),
            SizedBox(height: 30),
            Text(
              result,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              message,
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}