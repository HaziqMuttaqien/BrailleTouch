import 'package:flutter/material.dart';
import 'NumberDetailPage.dart';

class NumberPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
      // List of image filenames for the letters A to Z
      List<String> numbers = [
        '0', '1', '2', '3', '4',
        '5', '6', '7', '8', '9',
        '+', '-', '='
      ];

      return Scaffold(
        appBar: AppBar(
          title: Text(
            'Number',
            style: TextStyle(color: Colors.white),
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
          child: GridView.builder(
            padding: EdgeInsets.all(10),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4, // 4 images per row
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: numbers.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  // Navigate to the detail page of the selected letter
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          NumberDetailPage(number: numbers[index]),
                    ),
                  );
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/${numbers[index]}_number.png',
                      width: 50.0,
                      height: 50.0, // Adjust size as needed
                    ),
                    SizedBox(height: 5),
                    Text(
                      numbers[index],
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      );
  }
}
