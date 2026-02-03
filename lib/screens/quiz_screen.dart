import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentIndex = 0;
  int score = 0;

  final questions = [
    {
      'question': 'Which one is an Apple?',
      'options': ['🍎', '🐶', '⚽', '🐱'],
      'answer': '🍎',
    },
    {
      'question': 'Which number is Five?',
      'options': ['2', '5', '8', '3'],
      'answer': '5',
    },
  ];
void checkAnswer(String selected) async { // add async here
  if (selected == questions[currentIndex]['answer']) {
    score++;
  }

  if (currentIndex < questions.length - 1) {
    setState(() {
      currentIndex++;
    });
  } else {
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt('high_score', score);  // save score

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Quiz Finished 🎉'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Your score: $score / ${questions.length}'),
            const SizedBox(height: 10),
            Icon(Icons.emoji_events, size: 60, color: Colors.amber),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context); // back to home
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }
}



@override
Widget build(BuildContext context) {
  final current = questions[currentIndex];
  final options = current['options'] as List<String>;

  return Scaffold(
    appBar: AppBar(
      title: const Text('Quiz'),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: List.generate(
              questions.length,
              (index) => Icon(
                index < score ? Icons.star : Icons.star_border,
                color: Colors.amber,
              ),
            ),
          ),
        ),
      ),
    ),
    body: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            current['question'] as String,
            style: const TextStyle(fontSize: 22),
          ),
          const SizedBox(height: 30),
          ...List.generate(
            options.length,
            (index) {
              final option = options[index];
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: Colors.blueAccent,
                  ),
                  onPressed: () => checkAnswer(option),
                  child: Text(
                    option,
                    style: const TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    ),
  );
}

}
