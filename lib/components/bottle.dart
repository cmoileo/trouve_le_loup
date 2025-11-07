import 'package:bonfire/bonfire.dart';
import 'package:flutter/material.dart';

class Bottle extends GameComponent {
  static bool hasBeenPickedUp = false;
  late Sprite _sprite;

  Bottle(Vector2 position) : super() {
    this.position = position;
    size = Vector2.all(16);
  }

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    _sprite = await Sprite.load('items/empty_bottle.png');
    add(RectangleHitbox(size: size));
  }

  @override
  void render(Canvas canvas) {
    _sprite.render(canvas, size: size);
  }

  void showDialogue() {
    if (hasBeenPickedUp) return;
    hasBeenPickedUp = true;

    TalkDialog.show(gameRef.context, [
      Say(text: [const TextSpan(text: "*une bouteille vide...*")]),
    ], onClose: () {});
  }
}
