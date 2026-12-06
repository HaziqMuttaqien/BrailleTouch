import 'package:braille_touch/screens/AlphabetDictionary.dart';
import 'package:braille_touch/screens/NumberDictionary.dart';
import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart';
import 'dart:math';

class VibrationQuizPage extends StatefulWidget {
  @override
  _VibrationQuizPageState createState() => _VibrationQuizPageState();
}

class _VibrationQuizPageState extends State<VibrationQuizPage> {
  String currentLetter = ''; // Correct letter for the current quiz question
  String selectedLetter = ''; // To track the user's selection
  int _currentIndex = 0;


  final Map<String, List<int>> vibrationPatterns = {
    'A': [200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500], // Dot 1 active
    'B': [200, 1000, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500], // Dots 1, 3 active
    'C': [200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500], // Dots 1, 2 active
    'D': [200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500], // Dots 1, 2, 4 active
    'E': [200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500], // Dots 1, 4 active
    'F': [200, 1000, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500], // Dots 1, 2, 3 active
    'G': [200, 1000, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500], // Dots 1, 2, 3, 4 active
    'H': [200, 1000, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500], // Dots 1, 3, 4 active
    'I': [50, 500, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500], // Dots 2, 3 active
    'J': [50, 500, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500], // Dots 2, 3, 4 active
    'K': [200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500], // Dots 1, 5 active
    'L': [200, 1000, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500], // Dots 1, 3, 5 active
    'M': [200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500], // Dots 1, 2, 5 active
    'N': [200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500], // Dots 1, 2, 4, 5 active
    'O': [200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500], // Dots 1, 4, 5 active
    'P': [200, 1000, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500], // Dots 1, 2, 3, 5 active
    'Q': [200, 1000, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500], // Dots 1, 2, 3, 4, 5 active
    'R': [200, 1000, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500], // Dots 1, 3, 4, 5 active
    'S': [50, 500, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500], // Dots 2, 3, 5 active
    'T': [50, 500, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500], // Dots 2, 3, 4, 5 active
    'U': [200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500], // Dots 1, 5, 6 active
    'V': [200, 1000, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500], // Dots 1, 3, 5, 6 active
    'W': [50, 500, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500], // Dots 2, 3, 4, 6 active
    'X': [200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500], // Dots 1, 2, 5, 6 active
    'Y': [200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500], // Dots 1, 2, 4, 5, 6 active
    'Z': [200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500], // Dots 1, 4, 5, 6 active
  };

  // Function to trigger vibration for the letter
  Future<void> triggerVibration(String letter) async {
    if (await Vibration.hasVibrator() ?? false) {
      final pattern = vibrationPatterns[letter];
      if (pattern != null) {
        Vibration.vibrate(pattern: pattern);
      }
    } else {
      print("The device does not support vibration.");
    }
  }

  // Function to get a random letter and its vibration pattern
  void getRandomLetter() {
    final random = Random();
    List<String> letters = vibrationPatterns.keys.toList();
    currentLetter = letters[random.nextInt(letters.length)];
    triggerVibration(currentLetter); // Trigger the vibration for the new letter
  }

  // Function to submit the guess
  void submitGuess() {
    if (selectedLetter == currentLetter) {
      // Correct guess
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Correct!"),
          content: Text("You guessed the correct letter: $currentLetter"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                getRandomLetter(); // Get a new random letter and pattern
              },
              child: Text("Next"),
            ),
          ],
        ),
      );
    } else {
      // Incorrect guess
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Incorrect!"),
          content: Text("Not Quite. Try again! I know you can do it :)."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("OK"),
            ),
          ],
        ),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    getRandomLetter(); // Get a random letter when the app starts
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> widgetList = [
      // Pages for each BottomNavigationBar item
      _quizVibrationPage(),
      AlphabetPage(),
      NumberPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Vibration Quiz',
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
          ),
        ),
        child: IndexedStack(
          index: _currentIndex,
          children: widgetList,
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        backgroundColor: Colors.blue.shade800,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        onTap: (int newIndex) {
          setState(() {
            _currentIndex = newIndex;
          });
        },
        items: const [
          BottomNavigationBarItem(
            label: 'Quiz',
            icon: Icon(Icons.quiz_outlined),
          ),
          BottomNavigationBarItem(
            label: 'Alphabet',
            icon: Icon(Icons.text_format_sharp),
          ),
          BottomNavigationBarItem(
            label: 'Number',
            icon: Icon(Icons.format_list_numbered),
          ),
        ],
      ),
    );
  }

  Widget _quizVibrationPage() {
    return Center(
      child: Scrollbar(
        thumbVisibility: true,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text(
                'Guess the letter:',
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
              SizedBox(height: 30),
              Wrap(
                spacing: 60,
                runSpacing: 20.0,
                children: List.generate(26, (index) {
                  String letter = String.fromCharCode(index + 65); // A-Z
                  return ElevatedButton(
                    onPressed: () {
                      setState(() {
                        selectedLetter = letter; // Update the selected letter
                      });
                    },
                    child: Text(letter),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: selectedLetter == letter
                          ? Colors.blueAccent.shade700
                          : Colors.teal,
                    ),
                  );
                }),
              ),
              SizedBox(height: 50),
              GestureDetector(
                onLongPress: () => triggerVibration(currentLetter),
                onLongPressUp: () {
                  Vibration.cancel(); // Stops the vibration when the press is released
                },
                child: ElevatedButton.icon(
                  onPressed: () {}, // Empty because the long press will handle it
                  icon: Icon(Icons.vibration),
                  label: Text("Vibration"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                  ),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: submitGuess,
                child: Text("Submit Guess"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



