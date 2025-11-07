import 'package:bonfire/bonfire.dart';
import 'package:flutter/material.dart';
import '../components/eliott.dart';
import '../components/wardrobe.dart';

class Map3Screen extends StatefulWidget {
  const Map3Screen({super.key});

  @override
  State<Map3Screen> createState() => _Map3ScreenState();
}

class _Map3ScreenState extends State<Map3Screen> {
  BonfireGameInterface? _game;
  bool _playerControlsEnabled = true;

  @override
  void initState() {
    super.initState();
    Wardrobe.hasBeenTriggered = false;
    Wardrobe.isPlayerControlEnabled = true;
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _startGameChecks() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) {
        _checkWardrobeProximity();
      }
    });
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
              map: WorldMapByTiled(WorldMapReader.fromAsset('tiled/map3.json')),
              player: Eliott(Vector2(tileSize * 7.5, tileSize * 6.5)),
              playerControllers: _playerControlsEnabled
                  ? [Joystick(directional: JoystickDirectional())]
                  : [],
              cameraConfig: CameraConfig(
                zoom: getZoomFromMaxVisibleTile(context, tileSize, 15),
                moveOnlyMapArea: false,
                initPosition: Vector2(tileSize * 13, tileSize * 11),
              ),
              backgroundColor: Colors.black,
              components: [Wardrobe(Vector2(tileSize * 4.3, tileSize * 2.5))],
              onReady: (game) {
                _game = game;
                if (_game?.player != null) {
                  _game!.player!.lastDirection = Direction.left;
                  _game!.player!.lastDirectionHorizontal = Direction.left;
                  _game!.player!.idle();
                }
                _startGameChecks();
              },
            ),

            Positioned(
              top: 40,
              left: 20,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white54, width: 2),
                ),
                child: const Text(
                  'Map 3',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _disablePlayerControls() {
    setState(() {
      _playerControlsEnabled = false;
    });

    if (_game?.player != null) {
      _game!.player!.idle();
    }
  }

  void _checkWardrobeProximity() {
    if (!mounted || _game == null) {
      return;
    }

    final wardrobe = _game?.query<Wardrobe>().firstOrNull;
    final player = _game?.player;

    if (wardrobe != null && player != null && !Wardrobe.hasBeenTriggered) {
      final distance = wardrobe.position.distanceTo(player.position);

      if (distance < 50) {
        wardrobe.triggerMemory(context, _disablePlayerControls);
        return;
      }
    }

    if (mounted && !Wardrobe.hasBeenTriggered) {
      Future.delayed(
        const Duration(milliseconds: 200),
        _checkWardrobeProximity,
      );
    }
  }
}
