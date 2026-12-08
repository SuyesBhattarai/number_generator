import 'dart:math';

import 'package:material_ui/material_ui.dart';

class NumberGameController extends ChangeNotifier {
  final Random _random = Random();

  int leftNumber = 0;
  int rightNumber = 0;
  int correct = 0;
  int incorrect = 0;
  int rounds = 0;
  bool gameOver = false;
  String result = "Choose the Bigger Number";

  NumberGameController() {
    generateNumbers();
  }

  void generateNumbers() {
    leftNumber = _random.nextInt(100) + 1;
    do {
      rightNumber = _random.nextInt(100) + 1;
    } while (leftNumber == rightNumber);
  }

  void checkAnswer(bool chooseLeft) {
    if (gameOver) return;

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

    notifyListeners();
  }

  void resetGame() {
    correct = 0;
    incorrect = 0;
    rounds = 0;
    gameOver = false;
    result = "Choose the Bigger Number";
    generateNumbers();
    notifyListeners();
  }
}

class NumberGenerator extends StatelessWidget {
  NumberGenerator({super.key});

  final NumberGameController controller = NumberGameController();

  static const Color cyanAccent= Colors.cyanAccent;
  static const Color black = Colors.black;

  Widget numberBox(int number, bool isLeft) {
    return Expanded(
      child: GestureDetector(
        onTap: () => controller.checkAnswer(isLeft),
        child: Container(
          height: 100,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.black,
            border: Border.all(color: Colors.white, width: 2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            "$number",
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: cyanAccent,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Scaffold(
          backgroundColor: cyanAccent,
          appBar: AppBar(
            title: const Text(
              "Number Generator",
              style: TextStyle(color: Colors.black),
            ),
            centerTitle: true,
            backgroundColor: cyanAccent,
            elevation: 0,
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Round: ${controller.rounds} / 10",
                    style: const TextStyle(fontSize: 16, color: black),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    children: [
                      numberBox(controller.leftNumber, true),
                      const SizedBox(width: 20),
                      numberBox(controller.rightNumber, false),
                    ],
                  ),
                  const SizedBox(height: 35),
                  const Text(
                    "Result",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Correct : ${controller.correct}",
                    style: const TextStyle(fontSize: 20, color: Colors.black87),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Incorrect : ${controller.incorrect}",
                    style: const TextStyle(fontSize: 20, color: Colors.black),
                  ),
                  const SizedBox(height: 30),
                  Text(
                    controller.result,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 24),
                  OutlinedButton(
                    onPressed: controller.resetGame,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.red),
                    ),
                    child: const Text("Reset"),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}