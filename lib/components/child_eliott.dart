import 'dart:math';
import 'package:bonfire/bonfire.dart';
import '../util/child_sprite_sheet.dart';

class ChildEliott extends SimplePlayer with BlockMovementCollision {
  double _moveTimer = 0;
  final Random _random = Random();
  Direction? _currentDirection;
  bool _isMoving = false;

  ChildEliott(Vector2 position)
    : super(
        position: position,
        size: Vector2.all(16),
        speed: 15,
        animation: ChildSpriteSheet.childAnimations(),
      );

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(RectangleHitbox(size: Vector2(14, 14), position: Vector2(1, 1)));
  }

  @override
  void update(double dt) {
    super.update(dt);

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
}
