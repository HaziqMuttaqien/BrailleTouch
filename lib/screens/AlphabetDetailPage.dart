import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart'; // For vibration
import 'package:flutter_tts/flutter_tts.dart'; // For text-to-speech

class AlphabetDetailPage extends StatelessWidget {
  final String letter;

  AlphabetDetailPage({required this.letter});

  final FlutterTts tts = FlutterTts(); // Text-to-speech instance

  // Mapping each letter to its vibration pattern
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Alphabet $letter',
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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(flex: 2),
            Image.asset(
              'assets/images/${letter}_letter.png',
              width: 150.0,
              height: 150.0,
            ),
            SizedBox(height: 20.0),
            Text(
              letter,
              style: TextStyle(
                fontSize: 30.0,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Spacer(flex: 1),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () async {
                    await tts.setLanguage("en-US");
                    await tts.setPitch(1.0);
                    await tts.speak(letter);
                  },
                  icon: Icon(Icons.volume_up),
                  label: Text("Pronounce"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.tealAccent.shade700,
                  ),
                ),
                GestureDetector(
                  onLongPress: () async {
                    if (await Vibration.hasVibrator() ?? false) {  // Check if the device has vibrator
                      final pattern = vibrationPatterns[letter];
                      if (pattern != null) {
                        Vibration.vibrate(pattern: pattern);
                      }
                    } else {
                      print("The device does not support vibration.");
                    }
                  },
                  onLongPressUp: () {
                    Vibration.cancel(); // Stops the vibration once the press is released
                  },
                  child: ElevatedButton.icon(
                    onPressed: () {}, // Empty because the long press will handle it
                    icon: Icon(Icons.vibration),
                    label: Text("Vibration"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.tealAccent.shade700,
                    ),
                  ),
                )

              ],
            ),
            Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}



