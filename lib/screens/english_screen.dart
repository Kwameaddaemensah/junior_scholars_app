import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class EnglishScreen extends StatelessWidget {
  const EnglishScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      {
        'letter': 'A',
        'word': 'Apple',
        'image': 'assets/images/apple.webp',
        'sound': 'assets/sounds/apple.mp3',
      },
      {
        'letter': 'B',
        'word': 'Ball',
        'image': 'assets/images/ball.png',
        'sound': 'assets/sounds/ball.mp3',
      },
      {
        'letter': 'C',
        'word': 'Cat',
        'image': 'assets/images/cat.png',
        'sound': 'assets/sounds/cat.mp3',
      },
      {
        'letter': 'D',
        'word': 'Dog',
        'image': 'assets/images/dog.png',
        'sound': 'assets/sounds/dog.mp3',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('English'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            return WordCard(
              letter: items[index]['letter']!,
              word: items[index]['word']!,
              image: items[index]['image']!,
              sound: items[index]['sound']!,
            );
          },
        ),
      ),
    );
  }
}

class WordCard extends StatefulWidget {
  final String letter;
  final String word;
  final String image;
  final String sound;

  const WordCard({
    super.key,
    required this.letter,
    required this.word,
    required this.image,
    required this.sound,
  });

  @override
  State<WordCard> createState() => _WordCardState();
}

class _WordCardState extends State<WordCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  void playSound() async {
    await _controller.forward();
    await _controller.reverse();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: GestureDetector(
        onTap: playSound,
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 4,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(widget.image, height: 80),
              const SizedBox(height: 8),
              Text(
                widget.letter,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              Text(
                widget.word,
                style: const TextStyle(fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
