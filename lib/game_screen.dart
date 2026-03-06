import 'dart:async';
import 'package:flutter/material.dart';

import 'game_map.dart';
import 'game_painter.dart';
import 'score_display.dart';
import 'constants.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {

  Timer? gameTimer;

  double pacmanX = 1;
  double pacmanY = 1;

  String direction = "right";

  int score = 0;

  bool gameRunning = false;

  void startGame() {

    if (gameRunning) return;

    setState(() {
      gameRunning = true;
    });

    // immediate move for responsive controls
    movePacman();

    gameTimer = Timer.periodic(
      Duration(milliseconds: kGameSpeedMs.toInt()),
      (timer) {
        movePacman();
      },
    );

  }

  void resetGame() {

    setState(() {

      pacmanX = 1;
      pacmanY = 1;

      direction = "right";

      score = 0;

      gameRunning = false;

      gameTimer?.cancel();

      GameMap.resetMap();

    });

  }

  void changeDirection(String newDirection) {
    direction = newDirection;

    if (gameRunning) {
      // if already running, move immediately for snappy response
      movePacman();
    } else {
      // start the game when the user presses a direction
      startGame();
    }
  }
  void movePacman() {

    setState(() {

      double newX = pacmanX;
      double newY = pacmanY;

      switch (direction) {

        case "right":
          newX += 1;
          break;

        case "left":
          newX -= 1;
          break;

        case "up":
          newY -= 1;
          break;

        case "down":
          newY += 1;
          break;

      }

      int gridX = newX.toInt();
      int gridY = newY.toInt();

      if (!GameMap.isWall(gridX, gridY)) {

        pacmanX = newX;
        pacmanY = newY;

        final cell = GameMap.layout[gridY][gridX];

        if (cell == 0) {

          GameMap.layout[gridY][gridX] = 2;

          score += kNormalDotPoints;

        }

      }

    });

  }

  Widget buildControls() {

    return Column(
      children: [

        IconButton(
          icon: const Icon(Icons.keyboard_arrow_up, size: 40),
          color: Colors.white,
          onPressed: () => changeDirection("up"),
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            IconButton(
              icon: const Icon(Icons.keyboard_arrow_left, size: 40),
              color: Colors.white,
              onPressed: () => changeDirection("left"),
            ),

            const SizedBox(width: 40),

            IconButton(
              icon: const Icon(Icons.keyboard_arrow_right, size: 40),
              color: Colors.white,
              onPressed: () => changeDirection("right"),
            ),

          ],
        ),

        IconButton(
          icon: const Icon(Icons.keyboard_arrow_down, size: 40),
          color: Colors.white,
          onPressed: () => changeDirection("down"),
        ),

      ],
    );

  }

  @override
  void dispose() {

    gameTimer?.cancel();

    super.dispose();

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.black,

      body: Column(
        children: [

          ScoreDisplay(
            score: score,
            onReset: resetGame,
          ),

          Expanded(
            child: Center(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  // responsive: limit to max width 520 and keep aspect ratio
                  final maxWidth = constraints.maxWidth;
                  final boardWidth = maxWidth < 520 ? maxWidth * 0.95 : 520.0;
                  final boardHeight = boardWidth * (360 / 520);

                  return Container(

                    width: boardWidth,
                    height: boardHeight,

                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blue, width: 3),
                ),
                    child: CustomPaint(
                      painter: GamePainter(
                        pacmanX: pacmanX,
                        pacmanY: pacmanY,
                        direction: direction,
                      ),
                    ),

                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 20),

          buildControls(),

          const SizedBox(height: 20),

        ],
      ),

    );

  }

}