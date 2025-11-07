import 'package:bonfire/bonfire.dart';
import 'package:flutter/material.dart';
import '../util/letter_sprite_sheet.dart';

class Letter extends GameDecoration with Sensor {
  static bool hasBeenRead = false;

  Letter(Vector2 position)
    : super.withSprite(
        sprite: LetterSpriteSheet.letterSprite(),
        position: position,
        size: Vector2.all(16),
      );

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(RectangleHitbox(size: Vector2.all(16)));
  }

  void showLetter(BuildContext context) {
    if (hasBeenRead) return;

    hasBeenRead = true;

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.black.withOpacity(0.9),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.brown.shade100,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.brown.shade700, width: 3),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Lettre trouvée',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close, color: Colors.brown),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  height: 300,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.brown.shade300),
                  ),
                  child: const SingleChildScrollView(
                    child: Text(
                      'Mon cher Eliott, '
                      'Je ne sais pas si tu liras un jour ces lignes. J’ai longtemps cru qu’en taisant certaines choses, elles finiraient par s’effacer. Mais le passé ne disparaît pas, il change seulement de visage. '
                      'Tu étais si petit, et pourtant tu avais déjà compris que quelque chose n’allait pas. '
                      'Les soirs d’orage, tu tremblais avant même qu’il entre. '
                      'Je t’ai souvent dit de ne pas avoir peur du loup… mais j’aurais dû te dire que certains loups ne vivent pas dans les bois. '
                      'Il n’est pas aussi simple d’oublier qu’on le voudrait. '
                      'Même les murs gardent des traces. '
                      'Si un jour tu veux comprendre, retourne là où tout a commencé. '
                      'Ta mère.',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                        height: 1.5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown.shade600,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Fermer'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
