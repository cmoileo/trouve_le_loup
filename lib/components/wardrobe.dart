import 'package:bonfire/bonfire.dart';
import 'package:flutter/material.dart';
import '../util/wardrobe_sprite_sheet.dart';

class Wardrobe extends GameDecoration with Sensor {
  static bool hasBeenTriggered = false;
  static bool isPlayerControlEnabled = true;

  Wardrobe(Vector2 position)
    : super.withSprite(
        sprite: WardrobeSpriteSheet.wardrobeSprite(),
        position: position,
        size: Vector2.all(32),
      );

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(RectangleHitbox(size: Vector2.all(40)));
  }

  void triggerMemory(BuildContext context, Function() onDisableControls) {
    if (hasBeenTriggered) return;

    hasBeenTriggered = true;
    isPlayerControlEnabled = false;

    onDisableControls();

    TalkDialog.show(
      context,
      [
        Say(
          text: [
            const TextSpan(
              text: "Oh, je me rappelle maintenant...",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
      onClose: () {
        Future.delayed(const Duration(milliseconds: 1000), () {
          Navigator.of(context).pushReplacementNamed('/ending');
        });
      },
    );
  }
}
