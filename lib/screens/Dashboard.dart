import 'package:flutter/material.dart';

import 'AlphabetPage.dart';
import 'NumberPage.dart';
import 'QuizPage.dart';
import 'TutorialPage.dart';


class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  void onOptionClick(String option) {
    // Action when an option is clicked
    print('$option clicked!');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(
         title: Image.asset(
           'assets/images/BrailleLogo.png',
           height: 300.0,
           width: 200.0,
         ),
    backgroundColor: Colors.blue.shade800,
      centerTitle: true,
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
              _buildOptionBox(context, 'Alphabet', 250.0, 70.0, 20.0),
              SizedBox(height: 50.0),
              _buildOptionBox(context, 'Number', 250.0, 70.0, 20.0),
              SizedBox(height: 50.0),
              _buildOptionBox(context, 'Quiz Challenge', 250.0, 70.0, 20.0),
              SizedBox(height: 50.0),
              _buildOptionBox(context, 'Tutorial', 250.0, 70.0, 20.0),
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
        // Navigate to a new page based on the button text
        if (text == 'Alphabet') {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => AlphabetPage()));
        } else if (text == 'Number') {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => NumberPage()));
        } else if (text == 'Quiz Challenge') {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => QuizPage()));
        } else if (text == 'Tutorial') {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => TutorialPage()));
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

