import 'dart:math';
import 'package:bonfire/bonfire.dart';
import 'package:flutter/material.dart';
import '../util/mother_sprite_sheet.dart';

class Mother extends SimpleNpc with BlockMovementCollision {
  double _moveTimer = 0;
  final Random _random = Random();
  Direction? _currentDirection;
  bool _isMoving = false;
  static bool hasSpoken = false;
  static bool isTalking = false;

  Mother(Vector2 position)
    : super(
        position: position,
        size: Vector2.all(24),
        speed: 20,
        animation: MotherSpriteSheet.motherAnimations(),
      );

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(RectangleHitbox(size: Vector2(28, 28), position: Vector2(2, 2)));
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (isTalking) {
      idle();
      return;
    }

    _moveTimer += dt;

    if (_moveTimer > 2.0 + _random.nextDouble() * 2.0) {
      _moveTimer = 0;

      _isMoving = _random.nextBool();

      if (_isMoving) {
        final directions = [
          Direction.up,
          Direction.down,
          Direction.left,
          Direction.right,
        ];
        _currentDirection = directions[_random.nextInt(directions.length)];
      }
    }

    if (_isMoving && _currentDirection != null) {
      moveFromDirection(_currentDirection!);
    } else {
      idle();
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
              text:
                  "Eliott - Maman, dis-moi, l'autre jour j'ai repensé au loup qui venait quand j'étais petit. Qui était-ce ?",
            ),
          ],
        ),
        Say(
          text: [
            const TextSpan(
              text:
                  "Maman - Ah... Je pense que c'était juste un cauchemar, et qu'il n'existait pas.",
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
