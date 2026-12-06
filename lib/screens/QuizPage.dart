import 'package:flutter/material.dart';
import 'ReadingQuizPage.dart'; // Make sure to import the correct pages
import 'VibrationQuizPage.dart'; // Make sure to import the correct pages

class QuizPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Quiz Challenge',
          style: TextStyle(
            color: Colors.white, // Teal AppBar text color
          ),
        ),
        backgroundColor: Colors.blue.shade800,
      ),
      body: Container(
        decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.blue.shade800,
                Colors.blue.shade300,
                Colors.blue.shade200,
                Colors.blue.shade100,
                Colors.blue.shade200,
                Colors.blue.shade400,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            )
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildOptionBox(context, 'Reading Quiz', 250.0, 70.0, 20.0),
              SizedBox(height: 50.0),
              _buildOptionBox(context, 'Vibration Quiz', 250.0, 70.0, 20.0),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptionBox(BuildContext context, String text, double boxWidth,
      double boxHeight, double fontSize) {
    return GestureDetector(
      onTap: () {
        // Navigate to the appropriate quiz page
        if (text == 'Reading Quiz') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ReadingQuizPage()),
          );
        } else if (text == 'Vibration Quiz') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => VibrationQuizPage()),
          );
        }
      },
      child: Container(
        width: boxWidth,
        height: boxHeight,
        padding: EdgeInsets.symmetric(vertical: 15.0),
        decoration: BoxDecoration(
          color: Colors.tealAccent.shade700,
          borderRadius: BorderRadius.circular(10.0),
          border: Border.all(color: Colors.tealAccent.shade700, width: 2.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              offset: Offset(3, 3),
              blurRadius: 5,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: Colors.teal.shade50,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

