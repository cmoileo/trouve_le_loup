import 'package:bonfire/bonfire.dart';

class FatherSpriteSheet {
  static Future<SpriteAnimation> fatherAnimations() async {
    return SpriteAnimation.load(
      'sprites/player.png',
      SpriteAnimationData.sequenced(
        amount: 4,
        stepTime: 0.2,
        textureSize: Vector2.all(16),
        texturePosition: Vector2(0, 32),
      ),
    );
  }

  static SimpleDirectionAnimation fatherDirectionalAnimations() {
    return SimpleDirectionAnimation(
      idleUp: SpriteAnimation.load(
        'sprites/player.png',
        SpriteAnimationData.sequenced(
          amount: 1,
          stepTime: 0.2,
          textureSize: Vector2.all(16),
          texturePosition: Vector2(0, 48),
        ),
      ),
      idleDown: SpriteAnimation.load(
        'sprites/player.png',
        SpriteAnimationData.sequenced(
          amount: 1,
          stepTime: 0.2,
          textureSize: Vector2.all(16),
          texturePosition: Vector2(0, 0),
        ),
      ),
      idleLeft: SpriteAnimation.load(
        'sprites/player.png',
        SpriteAnimationData.sequenced(
          amount: 1,
          stepTime: 0.2,
          textureSize: Vector2.all(16),
          texturePosition: Vector2(0, 16),
        ),
      ),
      idleRight: SpriteAnimation.load(
        'sprites/player.png',
        SpriteAnimationData.sequenced(
          amount: 1,
          stepTime: 0.2,
          textureSize: Vector2.all(16),
          texturePosition: Vector2(0, 32),
        ),
      ),
      runUp: SpriteAnimation.load(
        'sprites/player.png',
        SpriteAnimationData.sequenced(
          amount: 4,
          stepTime: 0.2,
          textureSize: Vector2.all(16),
          texturePosition: Vector2(0, 112),
        ),
      ),
      runDown: SpriteAnimation.load(
        'sprites/player.png',
        SpriteAnimationData.sequenced(
          amount: 4,
          stepTime: 0.2,
          textureSize: Vector2.all(16),
          texturePosition: Vector2(0, 64),
        ),
      ),
      runLeft: SpriteAnimation.load(
        'sprites/player.png',
        SpriteAnimationData.sequenced(
          amount: 4,
          stepTime: 0.2,
          textureSize: Vector2.all(16),
          texturePosition: Vector2(0, 80),
        ),
      ),
      runRight: SpriteAnimation.load(
        'sprites/player.png',
        SpriteAnimationData.sequenced(
          amount: 4,
          stepTime: 0.2,
          textureSize: Vector2.all(16),
          texturePosition: Vector2(0, 96),
        ),
      ),
    );
  }
}
