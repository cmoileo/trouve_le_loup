import 'package:bonfire/bonfire.dart';

class PlayerSpriteSheet {
  static final Vector2 _frameSize = Vector2(16, 16);

  static const String _assetPath = 'player/eliott_adult.png';

  static final int _rowForIdleRight = 1 - 1;
  static final int _rowForIdleLeft = 2 - 1;
  static final int _rowForIdleDown = 3 - 1;
  static final int _rowForIdleUp = 4 - 1;
  static final int _rowForRunRight = 5 - 1;
  static final int _rowForRunLeft = 6 - 1;
  static final int _rowForRunUp = 8 - 1;
  static final int _rowForRunDown = 11 - 1;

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
  static Future<SpriteAnimation> idleDown() =>
      _animationFromRow(_rowForIdleDown, 4, 0.15);
  static Future<SpriteAnimation> idleUp() =>
      _animationFromRow(_rowForIdleUp, 4, 0.15);
  static Future<SpriteAnimation> runRight() =>
      _animationFromRow(_rowForRunRight, 6, 0.10);
  static Future<SpriteAnimation> runLeft() =>
      _animationFromRow(_rowForRunLeft, 6, 0.10);
  static Future<SpriteAnimation> runUp() =>
      _animationFromRow(_rowForRunUp, 6, 0.10);
  static Future<SpriteAnimation> runDown() =>
      _animationFromRow(_rowForRunDown, 6, 0.10);

  static SimpleDirectionAnimation playerAnimations() =>
      SimpleDirectionAnimation(
        idleRight: idleRight(),
        idleLeft: idleLeft(),
        idleDown: idleDown(),
        idleUp: idleUp(),
        runRight: runRight(),
        runLeft: runLeft(),
        runUp: runUp(),
        runDown: runDown(),
      );
}
