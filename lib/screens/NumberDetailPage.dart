import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart'; // For vibration
import 'package:flutter_tts/flutter_tts.dart'; // For text-to-speech

class NumberDetailPage extends StatelessWidget {
  final String number;

  NumberDetailPage({required this.number});

  final FlutterTts tts = FlutterTts(); // Text-to-speech instance

  // Mapping numbers and symbols to vibration patterns
  final Map<String, List<int>> vibrationPatterns = {
    '0': [50, 500, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500], // Dots 2, 3, 4 active
    '1': [200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500], // Same as A (Dot 1 active)
    '2': [200, 1000, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500], // Same as B (Dots 1, 3 active)
    '3': [200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500], // Same as C (Dots 1, 2 active)
    '4': [200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500], // Same as D (Dots 1, 2, 4 active)
    '5': [200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500], // Same as E (Dots 1, 4 active)
    '6': [200, 1000, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500], // Same as F (Dots 1, 2, 3 active)
    '7': [200, 1000, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500], // Same as G (Dots 1, 2, 3, 4 active)
    '8': [200, 1000, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500], // Same as H (Dots 1, 3, 4 active)
    '9': [50, 500, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500], // Same as I (Dots 2, 3 active)
    '-': [50, 500, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500], // Dots 5, 6 active
    '+': [50, 500, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500], // Dots 3, 4, 5 active
    '=': [50, 500, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500, 200, 1000, 0, 500], // Dots 3, 4, 5, 6 active
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Number $number',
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
              'assets/images/${number}_number.png',
              width: 150.0,
              height: 150.0,
            ),
            SizedBox(height: 20.0),
            Text(
              number,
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
                    await tts.speak(number);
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
                      final pattern = vibrationPatterns[number];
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
