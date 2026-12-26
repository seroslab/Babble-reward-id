
import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const BubbleRewardApp());
}

class BubbleRewardApp extends StatelessWidget {
  const BubbleRewardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bubble Reward ID',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
      ),
      home: const GameScreen(),
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final Random random = Random();

  final List<Color> colors = [
    const Color(0xFFFF65DB),
    const Color(0xFF19D7F5),
    const Color(0xFFB47BFF),
  ];

  late List<Color?> bubbles;

  int level = 1;
  int score = 0;
  int coins = 0;
  int target = 100;
  int popped = 0;

  @override
  void initState() {
    super.initState();
    createBubbles();
  }

  void createBubbles() {
    bubbles = List.generate(
      70,
      (_) => colors[random.nextInt(colors.length)],
    );
  }

  void popBubble(int index) {
    if (bubbles[index] == null) return;

    setState(() {
      bubbles[index] = null;
      score += 10;
      popped++;

      if (popped % 5 == 0) {
        coins += 1;
      }

      if (score >= target) {
        level++;
        score = 0;
        target += 50;
        popped = 0;
        createBubbles();
      }
    });
  }

  void resetGame() {
    setState(() {
      level = 1;
      score = 0;
      coins = 0;
      target = 100;
      popped = 0;
      createBubbles();
    });
  }

  Widget bubble(Color? color, int index) {
    if (color == null) {
      return const SizedBox.expand();
    }

    return GestureDetector(
      onTap: () => popBubble(index),
      child: Container(
        margin: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          border: Border.all(
            color: Colors.white.withOpacity(0.7),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.45),
              blurRadius: 7,
              offset: const Offset(1, 4),
            ),
          ],
          gradient: RadialGradient(
            center: const Alignment(-0.4, -0.5),
            radius: 0.9,
            colors: [
              Colors.white.withOpacity(0.75),
              color,
              color.withOpacity(0.9),
            ],
          ),
        ),
        child: Align(
          alignment: const Alignment(-0.35, -0.45),
          child: Container(
            width: 12,
            height: 7,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.8),
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
      ),
    );
  }

  Widget infoBox(String title, String value) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF32106E),
              Color(0xFF7130B5),
              Color(0xFF32106E),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.all(12),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: const Color(0xFF6800DD),
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: const Color(0xFFFFCC42),
                    width: 3,
                  ),
                ),
                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceAround,
                  children: [
                    infoBox('LEVEL', '$level'),
                    infoBox('KOIN', '$coins'),
                    IconButton(
                      onPressed: resetGame,
                      icon: const Icon(
                        Icons.refresh,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 8),
                child: Column(
                  children: [
                    Text(
                      'BUBBLE REWARD ID',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.w900,
                        color: Colors.amber.shade300,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: LinearProgressIndicator(
                        value: min(score / target, 1.0),
                        minHeight: 13,
                        backgroundColor: Colors.white24,
                        valueColor:
                            const AlwaysStoppedAnimation(
                          Color(0xFFFFD343),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'TARGET: $score / $target',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 12),
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: const Color(0xFFA8B8FF),
                    borderRadius: BorderRadius.circular(35),
                    border: Border.all(
                      color: const Color(0xFF542477),
                      width: 6,
                    ),
                  ),
                  child: GridView.builder(
                    physics:
                        const NeverScrollableScrollPhysics(),
                    itemCount: bubbles.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 7,
                      childAspectRatio: 1,
                    ),
                    itemBuilder: (context, index) {
                      return bubble(bubbles[index], index);
                    },
                  ),
                ),
              ),

              Container(
                margin: const EdgeInsets.fromLTRB(14, 5, 14, 18),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF9A38D9),
                      Color(0xFF5D16A3),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: Colors.amber,
                    width: 3,
                  ),
                ),
                child: Column(
                  children: [
                    const Text(
                      'HADIAH EKSTRA HARIAN',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Pecahkan bola dan kumpulkan skor!',
                      style: TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Koin permainan: $coins',
                      style: const TextStyle(
                        color: Colors.amber,
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
