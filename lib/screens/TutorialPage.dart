import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart';

class TutorialPage extends StatefulWidget {
  @override
  _TutorialPageState createState() => _TutorialPageState();
}

class _TutorialPageState extends State<TutorialPage> {
  PageController _pageController = PageController();
  int _currentIndex = 0;

  final Map<String, List<int>> vibrationPatterns = {
    'B': [200, 1000, 0, 500, 50, 500, 0, 500, 200, 1000, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500, 50, 500, 0, 500], // Dots 1, 3 active
  };

  final List<Widget> _tutorialSlides = [
    // Slide 1
    SlideContent(
      description:
      "Welcome to BrailleTouch Tutorial!\n\n"
          "What's Braille?\nBraille is a system of touch reading and writing for visually impaired people, in which raised dots represent the letters of the alphabet, number, punctuation marks, special symbols and so on.\n\n"
          "These character have rectangular blocks called cells which have tiny bumps call raised dots. The number and arrangement of these dots distinguish one character from another.\n\n"
          "Using BrailleTouch, you can learn how to imagine dots by vibration feedback.\n\n"
          "Quiz and challenges?\nThe quizzes are divided into two categories: Reading Braille Quiz and Vibration Braille Quiz.\n\n"
          "The Reading Braille Quiz is consists of 2 levels, each presenting Braille codes for users to guess the corresponding words.\n\n"
          "The Vibration Braille Quiz is consists of random vibration pattern, each presenting Braille codes by vibration, allowing users to guess the words.",
    ),
    // Slide 2 with Image
    SlideContent(
      description:
      "To read Braille dots through vibration, a specific pattern is required to understand the dots. This pattern always begins with dot 1 (upper left) and concludes with dot 6 (lower right).\n\n"
          "In this implementation, filled-color dots signify empty dots. The system provides distinct vibration feedback to helps users distinguish between raised and empty dots.\n\n"
          "Raised dots produce strong and long vibration, while empty dots produce soft and short vibration, allowing users to accurately read the Braille pattern.\n\n"
      "Press and hold the button at the bottom of the page to feel the vibration pattern representing the letter B. The vibration provides a long feedback at dots 1, 3 and short feedback at dots 2, 4, 5, and 6.",
      imagePath: 'assets/images/Tutorial_pattern.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Tutorial',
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
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemCount: _tutorialSlides.length,
                itemBuilder: (context, index) {
                  return _tutorialSlides[index];
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back_ios), // Change this icon if needed
                  onPressed: _currentIndex > 0
                      ? () {
                    _pageController.previousPage(
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                      : null,
                ),
                GestureDetector(
                  onLongPress: () async {
                    if (await Vibration.hasVibrator() ?? false) {
                      final pattern = vibrationPatterns['B'];
                      if (pattern != null) {
                        Vibration.vibrate(pattern: pattern);
                      }
                    } else {
                      print("The device does not support vibration.");
                    }
                  },
                  onLongPressUp: () {
                    Vibration.cancel();
                  },
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.vibration),
                    label: Text("Vibration Test"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade800,
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.arrow_forward_ios), // Change this icon if needed
                  onPressed: _currentIndex < _tutorialSlides.length - 1
                      ? () {
                    _pageController.nextPage(
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                      : null,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SlideContent extends StatelessWidget {
  final String description;
  final String? imagePath; // Optional image path

  SlideContent({required this.description, this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (imagePath != null) ...[
            Image.asset(
              imagePath!,
              height: 200,
              fit: BoxFit.contain,
            ),
            SizedBox(height: 20),
          ],
          Container(
            padding: EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.4), // Adjust the opacity here
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Text(
              description,
              style: TextStyle(
                fontSize: 15.0,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}

