import 'package:bonfire/bonfire.dart';
import 'package:flutter/material.dart';

class Frame extends GameComponent {
  static bool hasBeenViewed = false;
  late Sprite _sprite;

  Frame(Vector2 position) : super() {
    this.position = position;
    size = Vector2.all(16);
  }

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    _sprite = await Sprite.load('items/frame.png');
    add(RectangleHitbox(size: size));
  }

  @override
  void render(Canvas canvas) {
    _sprite.render(canvas, size: size);
  }

  void showPainting(BuildContext context) {
    if (hasBeenViewed) return;
    hasBeenViewed = true;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Stack(
            children: [
              Center(
                child: Container(
                  color: Colors.black.withOpacity(0.9),
                  child: Image.asset('assets/images/painting.png'),
                ),
              ),
              Positioned(
                top: 16,
                right: 16,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    padding: const EdgeInsets.all(8),
                    child: const Icon(
                      Icons.close,
                      color: Colors.black,
                      size: 24,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
