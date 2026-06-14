import 'package:flutter/material.dart';
import 'package:flutter_iq/Screens/list.dart';
import 'package:flutter_iq/Screens/result_screen.dart';

class cp_QuizScreen_easy extends StatefulWidget {
  const cp_QuizScreen_easy({super.key});

  @override
  State<cp_QuizScreen_easy> createState() => _FlutterQuizScreenState();
}

class _FlutterQuizScreenState extends State<cp_QuizScreen_easy> {
  int currentQuestionIndex = 0;
  int My_score = 0;
  bool isAnswered = false;
  int? selectedAnswerIndex;

  final List<Map<String, dynamic>> questions = [
    {
      "question":
          "Which data structure follows the Last In First Out (LIFO) principle?",
      "options": ["Queue", "Stack", "Array", "Linked List"],
      "answer": 1,
      "explanation": "A Stack follows the Last In First Out (LIFO) principle.",
      "code": """
List<int> stack = [];

stack.add(10);
stack.add(20);
stack.removeLast();
""",
    },

    {
      "question":
          "Which loop is commonly used when the number of iterations is known beforehand?",
      "options": ["while", "do-while", "for", "switch"],
      "answer": 2,
      "explanation":
          "A for loop is ideal when you know how many times the loop should run.",
      "code": """
for (int i = 0; i < 5; i++) {
  print(i);
}
""",
    },

    {
      "question":
          "Which algorithm is most efficient for searching in a sorted array?",
      "options": [
        "Linear Search",
        "Binary Search",
        "Bubble Sort",
        "Selection Sort",
      ],
      "answer": 1,
      "explanation":
          "Binary Search works on sorted arrays and has O(log n) complexity.",
      "code": """
int binarySearch(List<int> arr, int target) {
  int left = 0;
  int right = arr.length - 1;

  while (left <= right) {
    int mid = (left + right) ~/ 2;

    if (arr[mid] == target) return mid;

    if (arr[mid] < target) {
      left = mid + 1;
    } else {
      right = mid - 1;
    }
  }

  return -1;
}
""",
    },

    {
      "question": "What is the time complexity of traversing an array once?",
      "options": ["O(1)", "O(log n)", "O(n)", "O(n²)"],
      "answer": 2,
      "explanation": "Visiting each element exactly once requires O(n) time.",
      "code": """
for (int i = 0; i < arr.length; i++) {
  print(arr[i]);
}
""",
    },

    {
      "question":
          "Which data structure follows the First In First Out (FIFO) principle?",
      "options": ["Stack", "Queue", "Tree", "Graph"],
      "answer": 1,
      "explanation": "A Queue follows the First In First Out (FIFO) principle.",
      "code": """
Queue<int> queue = Queue();

queue.add(10);
queue.add(20);

queue.removeFirst();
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
            quizLevel: QuizLevel.easy,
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
                    "CP Quiz [Easy]",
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
