import 'package:flutter/material.dart';
import 'AlphabetDetailPage.dart';

class AlphabetPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    List<String> letters = [
      'A', 'B', 'C', 'D', 'E',
      'F', 'G', 'H', 'I', 'J',
      'K', 'L', 'M', 'N', 'O',
      'P', 'Q', 'R', 'S', 'T',
      'U', 'V', 'W', 'X', 'Y', 'Z'
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Alphabet',
          style: TextStyle(color: Colors.white),
        ),
        elevation: 0,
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
          itemCount: letters.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                // Navigate to the detail page of the selected letter
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        AlphabetDetailPage(letter: letters[index]),
                  ),
                );
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/${letters[index]}_letter.png',
                    width: 50.0,
                    height: 50.0, // Adjust size as needed
                  ),
                  SizedBox(height: 5),
                  Text(
                    letters[index],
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





