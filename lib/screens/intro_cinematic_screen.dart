import 'package:bonfire/bonfire.dart';
import 'package:flutter/material.dart';
import '../components/child_eliott.dart';
import '../components/mother.dart';
import '../components/wolf.dart';

class IntroCinematicScreen extends StatefulWidget {
  const IntroCinematicScreen({super.key});

  @override
  State<IntroCinematicScreen> createState() => _IntroCinematicScreenState();
}

class _IntroCinematicScreenState extends State<IntroCinematicScreen>
    with TickerProviderStateMixin {
  late AnimationController _textController;
  Mother? _mother;
  Wolf? _wolf;
  String _dialogueText = "";
  BonfireGameInterface? _game;

  @override
  void initState() {
    super.initState();

    _textController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );

    _startCinematic();
  }

  void _startCinematic() async {
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _dialogueText = "Eliott joue tranquillement...";
    });
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _dialogueText = "Cache-toi, le Grand Méchant Loup est là !";
    });

    await Future.delayed(const Duration(seconds: 3));

    setState(() {
      _dialogueText = "*CLANG*";
    });

    _game?.add(_wolf = Wolf(Vector2(16.0 * 10, 16.0 * 18)));
    await Future.delayed(const Duration(seconds: 2));

    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      Navigator.pushReplacementNamed(context, '/post-intro');
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const double tileSize = 16.0;

    return Scaffold(
      body: Container(
        color: Colors.black,
        child: Stack(
          children: [
            BonfireWidget(
              map: WorldMapByTiled(WorldMapReader.fromAsset('tiled/map.json')),
              player: ChildEliott(Vector2(tileSize * 5, tileSize * 6)),
              playerControllers: [],
              cameraConfig: CameraConfig(
                zoom: getZoomFromMaxVisibleTile(context, tileSize, 20),
                initPosition: Vector2(tileSize * 10, tileSize * 10),
              ),
              backgroundColor: const Color(0xFF1a1a2e),
              components: [Mother(Vector2(tileSize * 9, tileSize * 8))],
              onReady: (game) {
                _game = game;
              },
            ),

            Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.blue.withOpacity(0.2),
            ),

            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 60,
              child: Container(color: Colors.black),
            ),

            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              height: 60,
              child: Container(color: Colors.black),
            ),

            if (_dialogueText.isNotEmpty)
              Positioned(
                bottom: 80,
                left: 20,
                right: 20,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: Text(
                    _dialogueText,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
