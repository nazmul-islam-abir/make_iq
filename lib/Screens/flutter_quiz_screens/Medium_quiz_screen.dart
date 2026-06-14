import 'package:flutter/material.dart';
import 'package:flutter_iq/Screens/list.dart';
import 'package:flutter_iq/Screens/result_screen.dart';

class FlutterQuizScreen_medium extends StatefulWidget {
  const FlutterQuizScreen_medium({super.key});

  @override
  State<FlutterQuizScreen_medium> createState() => _FlutterQuizScreenState();
}

class _FlutterQuizScreenState extends State<FlutterQuizScreen_medium> {
  int currentQuestionIndex = 0;
  int My_score = 0;
  bool isAnswered = false;
  int? selectedAnswerIndex;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "Which widget is commonly used for scrollable lists?",
      "options": ["Stack", "Column", "ListView", "Expanded"],
      "answer": 2,
      "explanation": "ListView provides scrolling functionality.",
      "code": """
ListView(
  children: [
    Text("Item 1"),
    Text("Item 2"),
  ],
)
""",
    },

    {
      "question": "What is FutureBuilder used for?",
      "options": [
        "Animation",
        "Navigation",
        "Async data handling",
        "State management",
      ],
      "answer": 2,
      "explanation": "FutureBuilder handles asynchronous operations.",
      "code": """
FutureBuilder(
  future: fetchData(),
  builder: (context, snapshot) {
    return Container();
  },
)
""",
    },

    {
      "question": "Which widget layers children on top of each other?",
      "options": ["Row", "Column", "Stack", "GridView"],
      "answer": 2,
      "explanation": "Stack allows overlapping widgets.",
      "code": """
Stack(
  children: [
    Container(),
    Text("Hello"),
  ],
)
""",
    },

    {
      "question": "What does Navigator.push() do?",
      "options": ["Close app", "Open new screen", "Refresh UI", "Delete route"],
      "answer": 1,
      "explanation": "Navigator.push navigates to another page.",
      "code": """
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => HomePage(),
  ),
);
""",
    },

    {
      "question": "Which widget expands to fill available space?",
      "options": ["Padding", "Expanded", "Center", "Text"],
      "answer": 1,
      "explanation": "Expanded takes available space in Row or Column.",
      "code": """
Row(
  children: [
    Expanded(child: Container()),
  ],
)
""",
    },
  ];

  void checkAnswer(int index) {
    if (isAnswered) return;

    setState(() {
      selectedAnswerIndex = index;
      isAnswered = true;

      if (index == questions[currentQuestionIndex]["answer"]) {
        My_score++;
      }
    });
  }

  void nextQuestion() {
    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        isAnswered = false;
        selectedAnswerIndex = null;
      });
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => result_score(
            My_score,
            questions.length,
            (questions.length - My_score),
            quizLevel: QuizLevel.medium,
          ),
        ),
      );
    }
  }

  void restartQuiz() {
    Navigator.pop(context);

    setState(() {
      currentQuestionIndex = 0;
      My_score = 0;
      isAnswered = false;
      selectedAnswerIndex = null;
    });
  }

  Color getOptionColor(int index) {
    if (!isAnswered) return Colors.white;

    final correctAnswer = questions[currentQuestionIndex]["answer"];

    if (index == correctAnswer) {
      return Colors.green.shade300;
    }

    if (index == selectedAnswerIndex) {
      return Colors.red.shade300;
    }

    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestionIndex];

    final ButtonStyle primaryButtonStyle = ElevatedButton.styleFrom(
      backgroundColor: Colors.deepPurple,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      elevation: 5,
      shadowColor: Colors.deepPurpleAccent,
    );

    final ButtonStyle secondaryButtonStyle = ElevatedButton.styleFrom(
      backgroundColor: const Color.fromARGB(0, 255, 255, 255),
      foregroundColor: const Color.fromARGB(0, 104, 58, 183),
      padding: const EdgeInsets.all(14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: const Color.fromARGB(0, 179, 157, 219)),
      ),
      elevation: 0,
    );

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   Icon(Icons.menu),
                  Text(
                    "FLutter Quiz [Medium]",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  ElevatedButton(
                    style: secondaryButtonStyle,
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ListScreen()),
                    ),
                    child: const Icon(
                      Icons.cancel_presentation,
                      color: Colors.redAccent,
                      size: 30,
                    ),
                  ),
                ],
              ),
              const Divider(),
              SizedBox(height: 20),

              LinearProgressIndicator(
                value: (currentQuestionIndex + 1) / questions.length,
                minHeight: 8,
                borderRadius: BorderRadius.circular(20),
              ),

              const SizedBox(height: 20),

              Text(
                "Question ${currentQuestionIndex + 1}/${questions.length}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              Text(
                question["question"],
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              ...List.generate(
                question["options"].length,
                (index) => GestureDetector(
                  onTap: () => checkAnswer(index),
                  child: Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: getOptionColor(index),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.deepPurple),
                    ),
                    child: Text(
                      question["options"][index],
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ),

              if (isAnswered) ...[
                const SizedBox(height: 20),

                Text(
                  "Explanation",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green.shade700,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  question["explanation"],
                  style: const TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Demo Code",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Text(
                      question["code"],
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: primaryButtonStyle,
                  onPressed: isAnswered ? nextQuestion : null,
                  child: Text(
                    currentQuestionIndex == questions.length - 1
                        ? "Finish Quiz"
                        : "Next Question",
                  ),
                ),
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
