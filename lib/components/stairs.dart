import 'package:bonfire/bonfire.dart';

class Stairs extends GameComponent {
  Stairs(Vector2 position) : super() {
    this.position = position;
    size = Vector2(32, 80);
  }

  late Sprite _sprite;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    _sprite = await Sprite.load('items/stairs.png');
    add(RectangleHitbox(size: size));
  }

  @override
  void render(Canvas canvas) {
    _sprite.render(canvas, size: size);
  }

  void checkPlayerCollision(dynamic player, Function onComplete) {
    if (player != null) {
      final distance = position.distanceTo(player.position);
      if (distance < 20) {
        onComplete();
      }
    }
  }
}
