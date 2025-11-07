import 'package:bonfire/bonfire.dart';
import '../util/wolf_sprite_sheet.dart';

class Wolf extends SimpleNpc {
  Wolf(Vector2 position)
    : super(
        position: position,
        size: Vector2.all(24),
        animation: WolfSpriteSheet.wolfAnimations(),
      );

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(RectangleHitbox(size: Vector2(28, 28), position: Vector2(2, 2)));
  }

  @override
  void update(double dt) {
    super.update(dt);

    const slowSpeed = 3.0;
    position.y -= slowSpeed * dt;
  }
}
