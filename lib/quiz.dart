import 'package:flutter/material.dart';

class CyberSecurityQuizPage extends StatefulWidget {
  @override
  State<CyberSecurityQuizPage> createState() => _CyberSecurityQuizPageState();
}

class _CyberSecurityQuizPageState extends State<CyberSecurityQuizPage> {
  int currentQuestionIndex = 0;
  int correctCount = 0;
  int incorrectCount = 0;

  bool answered = false;
  int? selectedIndex;

  // Sample quiz questions
  final List<QuizQuestion> quizQuestions = [
    QuizQuestion(
      question: "Which password is strongest?",
      options: ["123456", "password", "MyP@ssw0rd!2026", "abcdefg"],
      correctIndex: 2,
      tip: "Use long passwords with uppercase, lowercase, numbers & symbols.",
    ),
    QuizQuestion(
      question: "You receive an email asking for your password. What should you do?",
      options: [
        "Reply with password",
        "Ignore it",
        "Click the link and enter password",
        "Forward to friend"
      ],
      correctIndex: 1,
      tip: "Never share passwords via email; it’s a phishing attempt.",
    ),
    QuizQuestion(
      question: "You connect to a free public Wi-Fi. What’s the safest action?",
      options: ["Access bank account", "Use VPN", "Download apps", "Ignore"],
      correctIndex: 1,
      tip: "Always use VPN on public Wi-Fi to protect your data.",
    ),
    QuizQuestion(
      question: "What should you do before sharing photos online?",
      options: [
        "Nothing",
        "Check for location metadata",
        "Remove EXIF data",
        "Both 2 & 3"
      ],
      correctIndex: 3,
      tip: "Removing location and personal info protects your privacy.",
    ),
    QuizQuestion(
      question: "How often should you change passwords for sensitive accounts?",
      options: ["Never", "Every 6–12 months", "Every day", "Only if hacked"],
      correctIndex: 1,
      tip: "Regular password updates reduce the risk of account takeover.",
    ),
  ];

  void submitAnswer(int index) {
    if (answered) return;

    setState(() {
      selectedIndex = index;
      answered = true;

      if (index == quizQuestions[currentQuestionIndex].correctIndex) {
        correctCount++;
      } else {
        incorrectCount++;
      }
    });
  }

  void nextQuestion() {
    setState(() {
      answered = false;
      selectedIndex = null;

      if (currentQuestionIndex < quizQuestions.length - 1) {
        currentQuestionIndex++;
      } else {
        // Quiz completed
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: Text("Quiz Completed!",style: TextStyle(fontFamily: 'Corpta'),),
            content: Text(
                "Correct: $correctCount\nIncorrect: $incorrectCount\nTotal: ${quizQuestions.length}",style: TextStyle(fontFamily: 'BitcountSingle',fontSize: 16)),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  setState(() {
                    currentQuestionIndex = 0;
                    correctCount = 0;
                    incorrectCount = 0;
                  });
                },
                child: Text("Restart",style: TextStyle(fontFamily: 'BitcountSingle',fontSize: 16)),
              ),
            ],
          ),
        );
      }
    });
  }

  Color getOptionColor(int index) {
    if (!answered) return Colors.blueGrey;

    if (index == quizQuestions[currentQuestionIndex].correctIndex) {
      return Colors.green;
    } else if (index == selectedIndex &&
        selectedIndex != quizQuestions[currentQuestionIndex].correctIndex) {
      return Colors.red;
    } else {
      return Colors.blueGrey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = quizQuestions[currentQuestionIndex];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("Cybersecurity Quiz",style: TextStyle(fontSize: 20,fontFamily: 'Corpta'),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              "Question ${currentQuestionIndex + 1} of ${quizQuestions.length}",
            style: TextStyle(fontSize: 18,fontFamily: 'Corpta'),
            ),
            const SizedBox(height: 20),
            Text(
              question.question,
              style: TextStyle(fontSize: 20,fontFamily: 'BitcountSingle'),
            ),
            const SizedBox(height: 20),
            const SizedBox(height: 20),
            ...List.generate(
              question.options.length,
                  (index) => GestureDetector(
                onTap: () => submitAnswer(index),
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  margin: EdgeInsets.symmetric(vertical: 6),
                  decoration: BoxDecoration(
                    color: answered
                        ? (index == question.correctIndex
                        ? Colors.green[100] // correct option background
                        : (selectedIndex == index ? Colors.red[100] : Colors.white))
                        : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: answered
                          ? (index == question.correctIndex
                          ? Colors.green
                          : (selectedIndex == index ? Colors.red : Colors.blueGrey))
                          : Colors.blueGrey,
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                    child: Center(
                      child: Text(
                        question.options[index],
                        style: TextStyle(
                          fontSize: 16,
                          fontFamily: 'BitcountSingle',
                          fontWeight: FontWeight.bold,
                          color: answered
                              ? (index == question.correctIndex
                              ? Colors.green[900]
                              : (selectedIndex == index ? Colors.red[900] : Colors.black87))
                              : Colors.black87,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
            if (answered)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    selectedIndex == question.correctIndex
                        ? "Correct!"
                        : "Incorrect!",
                    style: TextStyle(
                        fontSize: 18,
                        fontFamily: 'BitcountSingle',
                        fontWeight: FontWeight.bold,
                        color: selectedIndex == question.correctIndex
                            ? Colors.green
                            : Colors.red),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Tip: ${question.tip}",
                    style: TextStyle(fontFamily: 'BitcountSingle',fontSize: 16, color: Colors.white),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: nextQuestion,
                    child: Text(currentQuestionIndex ==
                        quizQuestions.length - 1
                        ? "Finish Quiz"
                        : "Next Question",style: TextStyle(fontFamily: 'BitcountSingle',fontSize: 16, color: Colors.red),),
                  )
                ],
              ),
            Spacer(),
            Text(
              "Correct: $correctCount | Incorrect: $incorrectCount",
              style: TextStyle(fontFamily: 'BitcountSingle',fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String tip;

  QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.tip,
  });
}
