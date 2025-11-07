import 'dart:math';
import 'package:bonfire/bonfire.dart';
import 'package:flutter/material.dart';
import '../util/father_sprite_sheet.dart';

class Father extends SimpleNpc with BlockMovementCollision {
  double _moveTimer = 0;
  final Random _random = Random();
  Direction? _currentDirection;
  static bool hasSpoken = false;
  static bool isTalking = false;

  Father(Vector2 position)
    : super(
        position: position,
        size: Vector2.all(24),
        speed: 20,
        animation: FatherSpriteSheet.fatherDirectionalAnimations(),
      );

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(RectangleHitbox(size: Vector2(28, 28), position: Vector2(2, 2)));
    scale = Vector2.all(2.0);
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (isTalking) {
      idle();
      return;
    }

    _moveTimer += dt;

    if (_moveTimer > 3.0 + _random.nextDouble() * 3.0) {
      _moveTimer = 0;

      final directions = [
        Direction.up,
        Direction.down,
        Direction.left,
        Direction.right,
      ];
      _currentDirection = directions[_random.nextInt(directions.length)];

      switch (_currentDirection!) {
        case Direction.up:
          moveUp();
          break;
        case Direction.down:
          moveDown();
          break;
        case Direction.left:
          moveLeft();
          break;
        case Direction.right:
          moveRight();
          break;
        default:
          idle();
      }
    }
  }

  void showDialogue() {
    if (hasSpoken) return;
    hasSpoken = true;
    isTalking = true;

    final player = gameRef.player;
    if (player != null) {
      final dx = player.position.x - position.x;
      final dy = player.position.y - position.y;

      if (dx.abs() > dy.abs()) {
        if (dx > 0) {
          lastDirection = Direction.right;
          lastDirectionHorizontal = Direction.right;
        } else {
          lastDirection = Direction.left;
          lastDirectionHorizontal = Direction.left;
        }
      } else {
        if (dy > 0) {
          lastDirection = Direction.down;
        } else {
          lastDirection = Direction.up;
        }
      }
      idle();
    }

    TalkDialog.show(
      gameRef.context,
      [
        Say(
          text: [
            const TextSpan(
              text: "*burp* attends... je peux tout t'expliquer *burp*",
            ),
          ],
        ),
      ],
      onClose: () {
        isTalking = false;
      },
    );
  }
}
