import 'package:bonfire/bonfire.dart';
import 'package:flame/flame.dart';
import 'package:flame/sprite.dart';

class MotherSpriteSheet {
  static final Vector2 _frameSize = Vector2(16, 16);
  static const String _assetPath = 'player/mother.png';

  static final int _rowForIdleRight = 0;
  static final int _rowForIdleLeft = 1;
  static final int _rowForRunRight = 4;
  static final int _rowForRunLeft = 5;

  static Future<SpriteSheet> get _sheet async {
    final image = await Flame.images.load(_assetPath);
    return SpriteSheet(image: image, srcSize: _frameSize);
  }

  static Future<SpriteAnimation> _animationFromRow(
    int row,
    int amount,
    double step,
  ) async {
    final sheet = await _sheet;
    return sheet.createAnimation(
      row: row,
      stepTime: step,
      from: 0,
      to: amount - 1,
    );
  }

  static Future<SpriteAnimation> idleRight() =>
      _animationFromRow(_rowForIdleRight, 4, 0.15);
  static Future<SpriteAnimation> idleLeft() =>
      _animationFromRow(_rowForIdleLeft, 4, 0.15);
  static Future<SpriteAnimation> runRight() =>
      _animationFromRow(_rowForRunRight, 6, 0.10);
  static Future<SpriteAnimation> runLeft() =>
      _animationFromRow(_rowForRunLeft, 6, 0.10);

  static SimpleDirectionAnimation motherAnimations() =>
      SimpleDirectionAnimation(
        idleRight: idleRight(),
        idleLeft: idleLeft(),
        runRight: runRight(),
        runLeft: runLeft(),
      );
}
