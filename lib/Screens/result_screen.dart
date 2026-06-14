import 'package:flutter/material.dart';
import 'package:flutter_iq/Screens/leaderboard.dart';
import 'package:flutter_iq/Screens/list.dart';
import 'package:flutter_iq/Screens/profile.dart';
import 'package:flutter_iq/Screens/settings_page.dart';
import 'package:flutter_iq/Screens/flutter_quiz_screens/easy_quiz_screen.dart';
import 'package:flutter_iq/Screens/flutter_quiz_screens/Medium_quiz_screen.dart';
import 'package:flutter_iq/Screens/flutter_quiz_screens/Hard_quiz_screen.dart';
import 'package:flutter_iq/Screens/flutter_quiz_screens/expert_quiz_screen.dart';

enum QuizLevel { easy, medium, hard, expert }

class result_score extends StatefulWidget {
  final int score;
  final int total_qus;
  final int wrong_count;
  final QuizLevel quizLevel;

  result_score(
    this.score,
    this.total_qus,
    this.wrong_count, {
    required this.quizLevel,
    super.key,
  });

  @override
  State<result_score> createState() => _result_scoreState();
}

class _result_scoreState extends State<result_score> {
  // This screen acts as the Leaderboard tab
  int _selectedIndex = 1;

  String get performanceMessage {
    final percent = widget.total_qus > 0
        ? (widget.score / widget.total_qus) * 100
        : 0;
    if (percent >= 90) return "Excellent";
    if (percent >= 75) return "Great";
    if (percent >= 50) return "Good";
    return "Keep Practicing";
  }

  @override
  Widget build(BuildContext context) {
    final percent = widget.total_qus > 0
        ? widget.score / widget.total_qus
        : 0.0;
    final percentText =
        ((percent * 100).clamp(0, 100)).toStringAsFixed(0) + "%";

    // ensure scroll area leaves space for bottom navigation to avoid overflow
    final bottomInset =
        MediaQuery.of(context).viewPadding.bottom + kBottomNavigationBarHeight;

    final topPlayers = <Map<String, dynamic>>[
      {"name": "Alice", "score": 98},
      {"name": "Bob", "score": 92},
      {"name": "Charlie", "score": 88},
      {
        "name": "You",
        "score": int.parse(
          ((widget.score / widget.total_qus) * 100).toStringAsFixed(0),
        ),
      },
    ]..sort((a, b) => (b['score'] as int).compareTo(a['score'] as int));

    return Scaffold(
      backgroundColor: const Color(0xFF2E3B5E),
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF5B4B8A), Color(0xFF2E3B5E)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: SingleChildScrollView(
              // add dynamic bottom padding so content doesn't overflow behind bottom nav
              padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + bottomInset),
              child: Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxWidth: 720),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.18),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Leaderboard",
                              style: TextStyle(
                                color: Colors.deepPurple.shade700,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "Top performers and your score",
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              percentText,
                              style: TextStyle(
                                color: Colors.grey.shade800,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              performanceMessage,
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    // Circular indicator + quick stats
                    SizedBox(
                      height: 240,
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Center(
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  SizedBox(
                                    height: 120,
                                    width: 120,
                                    child: CircularProgressIndicator(
                                      value: percent,
                                      strokeWidth: 12,
                                      backgroundColor: Colors.grey.shade200,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        percent >= 0.75
                                            ? const Color(0xFF4ECDC4)
                                            : percent >= 0.5
                                            ? const Color(0xFFFFB84D)
                                            : const Color(0xFFFF6B6B),
                                      ),
                                    ),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        percentText,
                                        style: TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.grey.shade800,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        "${widget.score}/${widget.total_qus}",
                                        style: TextStyle(
                                          color: Colors.grey.shade600,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(width: 12),

                          // quick stats column
                          Expanded(
                            flex: 3,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _statTileSmall(
                                  "Correct",
                                  "${widget.score}",
                                  Icons.check,
                                  Colors.green.shade600,
                                ),
                                const SizedBox(height: 8),
                                _statTileSmall(
                                  "Wrong",
                                  "${widget.wrong_count}",
                                  Icons.close,
                                  Colors.red.shade600,
                                ),
                                const SizedBox(height: 8),
                                _statTileSmall(
                                  "Questions",
                                  "${widget.total_qus}",
                                  Icons.question_answer,
                                  Colors.blue.shade600,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Leaderboard list
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: topPlayers.length,
                        separatorBuilder: (_, __) =>
                            Divider(height: 1, color: Colors.grey.shade200),
                        itemBuilder: (context, idx) {
                          final item = topPlayers[idx];
                          final isYou = item['name'] == 'You';
                          final rank = idx + 1;
                          return ListTile(
                            leading: CircleAvatar(
                              backgroundColor: isYou
                                  ? const Color(0xFF7B8BFF)
                                  : Colors.grey.shade200,
                              child: Text(
                                "$rank",
                                style: TextStyle(
                                  color: isYou ? Colors.white : Colors.black87,
                                ),
                              ),
                            ),
                            title: Text(
                              item['name'],
                              style: TextStyle(
                                fontWeight: isYou
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                            trailing: Text(
                              "${item['score']}%",
                              style: TextStyle(
                                color: isYou
                                    ? const Color(0xFF4ECDC4)
                                    : Colors.grey.shade800,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            tileColor: isYou
                                ? Colors.blue.withOpacity(0.04)
                                : null,
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Actions
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () {
                            // navigate back to the same quiz type the user took
                            Widget target;
                            switch (widget.quizLevel) {
                              case QuizLevel.easy:
                                target = const FlutterQuizScreen_easy();
                                break;
                              case QuizLevel.medium:
                                target = const FlutterQuizScreen_medium();
                                break;
                              case QuizLevel.hard:
                                target = const FlutterQuizScreen_hard();
                                break;
                              case QuizLevel.expert:
                                target = const FlutterQuizScreen_expert();
                                break;
                            }
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (_) => target),
                            );
                          },
                          icon: const Icon(Icons.replay),
                          label: const Text("Retry Quiz"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF7B8BFF),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        OutlinedButton.icon(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const ListScreen(),
                              ),
                            );
                          },
                          icon: const Icon(Icons.home),
                          label: const Text("Home"),
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: Colors.grey.shade300),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      // Bottom navbar: this screen represents the Leaderboard tab (index 1)
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });

          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ListScreen()),
            );
          }
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const LeaderboardPage()),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfilePage()),
            );
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsPage()),
            );
          }
        },
        selectedItemColor: const Color(0xFF7B8BFF),
        unselectedItemColor: Colors.grey,
        backgroundColor: const Color(0xFF212A56),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.leaderboard),
            label: 'Leaderboard',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  Widget _statTileSmall(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 8),
          // use Flexible to prevent overflow and ellipsis for long text
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
