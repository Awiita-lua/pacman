import 'package:flutter/material.dart';
import 'game_map.dart';

class GamePainter extends CustomPainter {

  final double pacmanX;
  final double pacmanY;
  final String direction;

  GamePainter({
    required this.pacmanX,
    required this.pacmanY,
    required this.direction,
  });

  @override
  void paint(Canvas canvas, Size size) {

    final rows = GameMap.layout.length;
    final cols = GameMap.layout[0].length;

    final cellWidth = size.width / cols;
    final cellHeight = size.height / rows;

    final wallPaint = Paint()..color = Colors.blue;
    final dotPaint = Paint()..color = Colors.yellow;

    for (int y = 0; y < rows; y++) {
      for (int x = 0; x < cols; x++) {

        final cell = GameMap.layout[y][x];

        final rect = Rect.fromLTWH(
          x * cellWidth,
          y * cellHeight,
          cellWidth,
          cellHeight,
        );

        if (cell == 1) {
          canvas.drawRect(rect, wallPaint);
        }

        if (cell == 0) {
          canvas.drawCircle(
            Offset(
              x * cellWidth + cellWidth / 2,
              y * cellHeight + cellHeight / 2,
            ),
            4,
            dotPaint,
          );
        }

      }
    }

    final pacmanPaint = Paint()..color = Colors.yellow;

    double startAngle = 0;

    switch (direction) {
      case "right":
        startAngle = 0.25;
        break;
      case "left":
        startAngle = 3.25;
        break;
      case "up":
        startAngle = 4.75;
        break;
      case "down":
        startAngle = 1.75;
        break;
    }

    final pacmanCenter = Offset(
      pacmanX * cellWidth + cellWidth / 2,
      pacmanY * cellHeight + cellHeight / 2,
    );

    canvas.drawArc(
      Rect.fromCircle(
        center: pacmanCenter,
        radius: cellWidth / 2.2,
      ),
      startAngle,
      5,
      true,
      pacmanPaint,
    );

    final eyePaint = Paint()..color = Colors.black;

    canvas.drawCircle(
      Offset(
        pacmanCenter.dx + cellWidth * 0.15,
        pacmanCenter.dy - cellHeight * 0.15,
      ),
      cellWidth * 0.08,
      eyePaint,
    );

  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;

}