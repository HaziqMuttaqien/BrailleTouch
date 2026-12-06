import 'package:flutter/material.dart';
import 'package:braille_touch/screens/AlphabetDictionary.dart';
import 'package:braille_touch/screens/NumberDictionary.dart';


class ReadingQuizPage extends StatefulWidget {
  @override
  _ReadingQuizPageState createState() => _ReadingQuizPageState();
}

class _ReadingQuizPageState extends State<ReadingQuizPage> {
  int _currentQuestionIndex = 0;
  int _correctAnswers = 0;
  int _currentIndex = 0;
  List<Map<String, dynamic>> _questions = [];
  List<String> _userAnswer = [];

  final TextEditingController _controller = TextEditingController();

  // The questions for Level 1
  final List<Map<String, dynamic>> _level1Questions = [
    {'image': 'assets/images/A_letter.png', 'answer': 'A'},
    {'image': 'assets/images/G_letter.png', 'answer': 'G'},
    {'image': 'assets/images/J_letter.png', 'answer': 'J'},
    {'image': 'assets/images/Y_letter.png', 'answer': 'Y'},
    {'image': 'assets/images/T_letter.png', 'answer': 'T'},
    {'image': 'assets/images/O_letter.png', 'answer': 'O'},
    {'image': 'assets/images/M_letter.png', 'answer': 'M'},
    {'image': 'assets/images/Q_letter.png', 'answer': 'Q'},
    {'image': 'assets/images/N_letter.png', 'answer': 'N'},
    {'image': 'assets/images/X_letter.png', 'answer': 'X'},
  ];

  // The questions for Level 2
  final List<Map<String, dynamic>> _level2Questions = [
    {'image': 'assets/images/CAT_image.png', 'answer': 'CAT'},
    {'image': 'assets/images/DOG_image.png', 'answer': 'DOG'},
    {'image': 'assets/images/ONE_image.png', 'answer': 'ONE'},
    {'image': 'assets/images/TWO_image.png', 'answer': 'TWO'},
    {'image': 'assets/images/BYE_image.png', 'answer': 'BYE'},
    {'image': 'assets/images/SHOE_image.png', 'answer': 'SHOE'},
    {'image': 'assets/images/FOOD_image.png', 'answer': 'FOOD'},
    {'image': 'assets/images/TREE_image.png', 'answer': 'TREE'},
    {'image': 'assets/images/HELLO_image.png', 'answer': 'HELLO'},
    {'image': 'assets/images/2_CATS_image.png', 'answer': '2 CATS'},
  ];

  int _currentLevel = 1; // Track which level the user is on

  @override
  void initState() {
    super.initState();
    _userAnswer = List.generate(
      _level1Questions[_currentQuestionIndex]['answer'].length,
          (_) => '',
    );
  }

  void _nextQuestion() {
    if (_currentQuestionIndex <
        (_currentLevel == 1 ? _level1Questions.length : _level2Questions.length) -
            1) {
      setState(() {
        _currentQuestionIndex++;
        _controller.clear();
        _userAnswer = List.generate(
          (_currentLevel == 1
              ? _level1Questions[_currentQuestionIndex]['answer']
              : _level2Questions[_currentQuestionIndex]['answer']).length,
              (_) => '',
        );
      });
    } else {
      _showCongratulationScreen();
    }
  }

  void _checkAnswer() {
    String correctAnswer = _currentLevel == 1
        ? _level1Questions[_currentQuestionIndex]['answer']
        : _level2Questions[_currentQuestionIndex]['answer'];
    if (_userAnswer.join().toUpperCase() == correctAnswer) {
      setState(() {
        _correctAnswers++;
      });
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Correct!')));
      _nextQuestion();
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Incorrect! Try Again.')));
    }
  }

  void _onLetterTap(int index) {
    _controller.text = _userAnswer[index]; // Set the text to current letter value
    FocusScope.of(context).requestFocus(FocusNode()); // Close the keyboard when clicking a letter
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Enter Letter"),
        content: TextField(
          controller: _controller,
          onChanged: (value) {
            setState(() {
              if (value.isNotEmpty) {
                _userAnswer[index] = value.toUpperCase(); // Store the input letter
              }
            });
          },
          decoration: InputDecoration(hintText: "Enter letter"),
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _userAnswer[index] = _controller.text.toUpperCase(); // Finalize input
              });
              Navigator.pop(context); // Close dialog
            },
            child: Text("Done"),
          ),
        ],
      ),
    );
  }

  void _showCongratulationScreen() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Congratulations on completing Level $_currentLevel!"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Quiz Score: $_correctAnswers/10",
              style: TextStyle(fontSize: 13),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_currentLevel == 1) {
                  setState(() {
                    _currentLevel = 2;
                    _correctAnswers = 0;
                    _currentQuestionIndex = 0;
                    _userAnswer = List.generate(
                      _level2Questions[_currentQuestionIndex]['answer'].length,
                          (_) => '',
                    );
                  });
                  Navigator.pop(context);
                } else {
                  Navigator.pop(context);
                  Navigator.pop(context);
                }
              },
              child: Text(_currentLevel == 1
                  ? 'Go to Next Level'
                  : 'Back to Main Menu'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.tealAccent.shade700,
                padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> questions =
    _currentLevel == 1 ? _level1Questions : _level2Questions;
    String answer = questions[_currentQuestionIndex]['answer'];

    List<Widget> widgetList = [
      // Pages for each BottomNavigationBar item
      _quizPage(questions, answer),
      AlphabetPage(),
      NumberPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Reading Quiz',
            style: TextStyle(color: Colors.white)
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

  Widget _quizPage(List<Map<String, dynamic>> questions, String answer) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(questions[_currentQuestionIndex]['image']),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(answer.length, (index) {
              return GestureDetector(
                onTap: () => _onLetterTap(index), // Add logic if needed
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Container(
                    width: 40,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.teal),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      _userAnswer[index].isEmpty ? '_' : _userAnswer[index], // Replace with dynamic user input logic
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              );
            }),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: _checkAnswer,
            child: Text('Submit Answer'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.tealAccent.shade700,
              padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Question ${_currentQuestionIndex + 1} of ${questions.length}',
            style: TextStyle(fontSize: 16, color: Colors.white),
          ),
        ],
      ),
    );
  }
}








