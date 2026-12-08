import 'dart:math';

import 'package:material_ui/material_ui.dart';

class NumberGenerator extends StatefulWidget {
  const NumberGenerator({super.key});

  @override
  State<NumberGenerator> createState() => _NumberGeneratorState();
}

class _NumberGeneratorState extends State<NumberGenerator> {
  final Random random = Random();

  int leftNumber = 0;
  int rightNumber = 0;
  int correct = 0;
  int incorrect = 0;
  int rounds = 0;
  bool gameOver = false;
  String result = "Choose the Bigger Number";

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  void generateNumbers() {
    leftNumber = random.nextInt(100) + 1;
    do {
      rightNumber = random.nextInt(100) + 1;
    } while (leftNumber == rightNumber);
  }

  void checkAnswer(bool chooseLeft) {
    if (gameOver) return;

    setState(() {
      rounds++;

      if (chooseLeft == (leftNumber > rightNumber)) {
        correct++;
        result = "Correct!";
      } else {
        incorrect++;
        result = "Incorrect!";
      }

      if (rounds == 10) {
        gameOver = true;
        if (correct > incorrect) {
          result = "You Won!";
        } else if (incorrect > correct) {
          result = "You Lost!";
        } else {
          result = "Draw!";
        }
      } else {
        generateNumbers();
      }
    });
  }

  void resetGame() {
    setState(() {
      correct = 0;
      incorrect = 0;
      rounds = 0;
      gameOver = false;
      result = "Choose the Bigger Number";
      generateNumbers();
    });
  }

  Widget numberBox(int number, bool isLeft) {
    return Expanded(
      child: GestureDetector(
        onTap: () => checkAnswer(isLeft),
        child: Container(
          height: 100,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.black, width: 3),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            "$number",
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Number Generator",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Round: $rounds / 10",
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 30),
              Row(
                children: [
                  numberBox(leftNumber, true),
                  const SizedBox(width: 20),
                  numberBox(rightNumber, false),
                ],
              ),
              const SizedBox(height: 35),
              const Text(
                "Result",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Text("Correct : $correct", style: const TextStyle(fontSize: 20)),
              const SizedBox(height: 12),
              Text("Incorrect : $incorrect", style: const TextStyle(fontSize: 20)),
              const SizedBox(height: 30),
              Text(
                result,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              OutlinedButton(
                onPressed: resetGame,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.black,
                  side: const BorderSide(color: Colors.black),
                ),
                child: const Text("Reset"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}