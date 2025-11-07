import 'package:bonfire/bonfire.dart';
import 'package:flutter/material.dart';
import '../components/eliott.dart';
import '../components/sister.dart';
import '../components/letter.dart';
import '../components/toy.dart';

class Map2Screen extends StatefulWidget {
  const Map2Screen({super.key});

  @override
  State<Map2Screen> createState() => _Map2ScreenState();
}

class _Map2ScreenState extends State<Map2Screen> {
  BonfireGameInterface? _game;
  bool _isNearSister = false;
  bool _isNearLetter = false;
  bool _isNearToy = false;
  bool _hasTriggeredMap3Transition = false;
  int _cluesFound = 0;

  @override
  void initState() {
    super.initState();
    Sister.hasSpoken = false;
    Sister.isTalking = false;
    Letter.hasBeenRead = false;
    Toy.hasBeenExamined = false;
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _startGameChecks() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) {
        _checkSisterProximity();
        _checkLetterProximity();
        _checkToyProximity();
        _checkMap3Transition();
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
              map: WorldMapByTiled(WorldMapReader.fromAsset('tiled/map2.json')),
              player: Eliott(Vector2(tileSize * 3, tileSize * 11)),
              playerControllers: [Joystick(directional: JoystickDirectional())],
              cameraConfig: CameraConfig(
                zoom: getZoomFromMaxVisibleTile(context, tileSize, 15),
                moveOnlyMapArea: false,
                initPosition: Vector2(tileSize * 3, tileSize * 12),
              ),
              backgroundColor: Colors.black,
              components: [
                Sister(Vector2(tileSize * 2, tileSize * 8)),
                Letter(Vector2(tileSize * 1, tileSize * 5)),
                Toy(Vector2(tileSize * 12, tileSize * 10.5)),
              ],
              onReady: (game) {
                _game = game;
                _startGameChecks();
              },
            ),

            if (_isNearSister)
              Positioned(
                bottom: 150,
                right: 20,
                child: FloatingActionButton(
                  backgroundColor: Colors.white.withOpacity(0.9),
                  onPressed: () {
                    final sister = _game?.query<Sister>().firstOrNull;
                    if (sister != null && _game?.player != null) {
                      final distance = sister.position.distanceTo(
                        _game!.player!.position,
                      );
                      if (distance < 40 && !Sister.hasSpoken) {
                        sister.showDialogue();
                        setState(() {
                          _cluesFound++;
                          _isNearSister = false;
                        });
                      }
                    }
                  },
                  child: const Icon(Icons.chat, color: Colors.black),
                ),
              ),

            if (_isNearLetter)
              Positioned(
                bottom: 150,
                left: 20,
                child: FloatingActionButton(
                  backgroundColor: Colors.brown.withOpacity(0.9),
                  onPressed: () {
                    final letter = _game?.query<Letter>().firstOrNull;
                    if (letter != null && _game?.player != null) {
                      final distance = letter.position.distanceTo(
                        _game!.player!.position,
                      );
                      if (distance < 40 && !Letter.hasBeenRead) {
                        letter.showLetter(context);
                        setState(() {
                          _cluesFound++;
                          _isNearLetter = false;
                        });
                      }
                    }
                  },
                  child: const Icon(Icons.mail, color: Colors.white),
                ),
              ),

            if (_isNearToy)
              Positioned(
                bottom: 150,
                left: 100,
                child: FloatingActionButton(
                  backgroundColor: Colors.orange.withOpacity(0.9),
                  onPressed: () {
                    final toy = _game?.query<Toy>().firstOrNull;
                    if (toy != null && _game?.player != null) {
                      final distance = toy.position.distanceTo(
                        _game!.player!.position,
                      );
                      if (distance < 40 && !Toy.hasBeenExamined) {
                        toy.showToyMessage(context);
                        setState(() {
                          _cluesFound++;
                          _isNearToy = false;
                        });
                      }
                    }
                  },
                  child: const Icon(Icons.toys, color: Colors.white),
                ),
              ),

            Positioned(
              top: 40,
              right: 20,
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
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.lightbulb, color: Colors.amber, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      '$_cluesFound/3',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _checkSisterProximity() {
    if (!mounted || _game == null) {
      return;
    }

    final sister = _game?.query<Sister>().firstOrNull;
    final player = _game?.player;

    if (sister != null && player != null) {
      final distance = sister.position.distanceTo(player.position);
      final isNear = distance < 40 && !Sister.hasSpoken;

      if (isNear != _isNearSister) {
        _isNearSister = isNear;
        if (mounted) {
          setState(() {});
        }
      }
    }

    if (mounted) {
      Future.delayed(const Duration(milliseconds: 300), _checkSisterProximity);
    }
  }

  void _checkLetterProximity() {
    if (!mounted || _game == null) {
      return;
    }

    final letter = _game?.query<Letter>().firstOrNull;
    final player = _game?.player;

    if (letter != null && player != null) {
      final distance = letter.position.distanceTo(player.position);
      final isNear = distance < 40 && !Letter.hasBeenRead;

      if (isNear != _isNearLetter) {
        _isNearLetter = isNear;
        if (mounted) {
          setState(() {});
        }
      }
    }

    if (mounted) {
      Future.delayed(const Duration(milliseconds: 300), _checkLetterProximity);
    }
  }

  void _checkToyProximity() {
    if (!mounted || _game == null) {
      return;
    }

    final toy = _game?.query<Toy>().firstOrNull;
    final player = _game?.player;

    if (toy != null && player != null) {
      final distance = toy.position.distanceTo(player.position);
      final isNear = distance < 40 && !Toy.hasBeenExamined;

      if (isNear != _isNearToy) {
        _isNearToy = isNear;
        if (mounted) {
          setState(() {});
        }
      }
    }

    if (mounted) {
      Future.delayed(const Duration(milliseconds: 300), _checkToyProximity);
    }
  }

  void _checkMap3Transition() {
    if (!mounted || _game == null || _hasTriggeredMap3Transition) {
      return;
    }

    final player = _game?.player;

    if (player != null && _cluesFound >= 3) {
      final playerX = player.position.x / 16.0;
      final playerY = player.position.y / 16.0;

      final isInTransitionZone =
          playerX >= 1 && playerX <= 5 && playerY >= 1 && playerY <= 4;

      if (isInTransitionZone) {
        _hasTriggeredMap3Transition = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            Navigator.of(context).pushReplacementNamed('/map3');
          }
        });
        return;
      }
    }

    if (mounted) {
      Future.delayed(const Duration(milliseconds: 300), _checkMap3Transition);
    }
  }
}
