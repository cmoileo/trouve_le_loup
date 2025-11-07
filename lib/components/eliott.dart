import 'package:bonfire/bonfire.dart';
import '../util/player_sprite_sheet.dart';

class Eliott extends SimplePlayer with BlockMovementCollision {
  Eliott(Vector2 position)
    : super(
        position: position,
        size: Vector2.all(24),
        speed: 60,
        animation: PlayerSpriteSheet.playerAnimations(),
      );

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    add(
      RectangleHitbox(
        size: Vector2(28, 12),
        position: Vector2(2, 20),
        collisionType: CollisionType.active,
      ),
    );
  }

  @override
  void update(double dt) {
    super.update(dt);
  }
}
