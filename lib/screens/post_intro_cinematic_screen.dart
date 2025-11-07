import 'package:bonfire/bonfire.dart';
import 'package:flutter/material.dart';
import '../components/eliott.dart';
import '../components/mother.dart';
import '../components/bottle.dart';
import '../components/frame.dart';

class PostIntroCinematicScreen extends StatefulWidget {
  const PostIntroCinematicScreen({super.key});

  @override
  State<PostIntroCinematicScreen> createState() =>
      _PostIntroCinematicScreenState();
}

class _PostIntroCinematicScreenState extends State<PostIntroCinematicScreen>
    with TickerProviderStateMixin {
  late AnimationController _textController;
  late AnimationController _letterboxFadeController;
  late AnimationController _zoomController;
  Eliott? _eliott;
  String _dialogueText = "";
  BonfireGameInterface? _game;
  bool _cinematicComplete = false;
  bool _isNearMother = false;
  bool _isNearBottle = false;
  bool _isNearFrame = false;
  int _cluesFound = 0;

  @override
  void initState() {
    super.initState();

    _textController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );

    _letterboxFadeController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _zoomController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _startCinematic();
  }

  void _startCinematic() async {
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _dialogueText = "15 𝘢𝘯𝘴 𝘱𝘭𝘶𝘴 𝘵𝘢𝘳𝘥...";
    });
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _dialogueText = "";
    });

    _game?.add(_eliott = Eliott(Vector2(16.0 * 10, 16.0 * 15)));
    await Future.delayed(const Duration(milliseconds: 500));

    _eliott?.moveUp(speed: 30);

    const totalDistance = 5 * 16.0;
    const speed = 30.0;
    final duration = (totalDistance / speed * 1000).toInt();

    await Future.delayed(Duration(milliseconds: duration));

    _eliott?.idle();

    setState(() {
      _dialogueText = "Maman - Ah, tu es rentré !";
    });
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _dialogueText = "Eliott - Salut !";
    });
    await Future.delayed(const Duration(milliseconds: 1500));

    setState(() {
      _dialogueText =
          "*𝘑𝘦 𝘮𝘦 𝘥𝘦𝘮𝘢𝘯𝘥𝘦 𝘲𝘶𝘪 é𝘵𝘢𝘪𝘵 𝘤𝘦 𝘭𝘰𝘶𝘱 𝘪𝘭 𝘺 𝘢 15 𝘢𝘯𝘴...*";
    });
    await Future.delayed(const Duration(seconds: 3));

    setState(() {
      _dialogueText = "";
    });

    setState(() {
      _cinematicComplete = true;
    });

    final zoomStart = getZoomFromMaxVisibleTile(context, 16.0, 20);
    final zoomEnd = getZoomFromMaxVisibleTile(context, 16.0, 15);

    _zoomController.addListener(() {
      _game?.camera.zoom =
          zoomStart + (zoomEnd - zoomStart) * _zoomController.value;
    });

    _letterboxFadeController.forward();
    _zoomController.forward();

    // Démarrer les vérifications de proximité
    _checkMotherProximity();
    _checkBottleProximity();
    _checkFrameProximity();
    _checkStairsCollision();
  }

  @override
  void dispose() {
    _textController.dispose();
    _letterboxFadeController.dispose();
    _zoomController.dispose();
    super.dispose();
  }

  void _checkMotherProximity() {
    if (!_cinematicComplete || _game == null) return;

    final mother = _game?.query<Mother>().firstOrNull;
    if (mother != null && _game?.player != null) {
      final distance = mother.position.distanceTo(_game!.player!.position);
      final isNear = distance < 40 && !Mother.hasSpoken;

      if (isNear != _isNearMother) {
        setState(() {
          _isNearMother = isNear;
        });
      }
    }

    if (mounted) {
      Future.delayed(const Duration(milliseconds: 100), _checkMotherProximity);
    }
  }

  void _checkBottleProximity() {
    if (!_cinematicComplete || _game == null) return;

    final bottle = _game?.query<Bottle>().firstOrNull;
    if (bottle != null && _game?.player != null) {
      final distance = bottle.position.distanceTo(_game!.player!.position);
      final isNear = distance < 40 && !Bottle.hasBeenPickedUp;

      if (isNear != _isNearBottle) {
        setState(() {
          _isNearBottle = isNear;
        });
      }
    }

    if (mounted) {
      Future.delayed(const Duration(milliseconds: 100), _checkBottleProximity);
    }
  }

  void _checkFrameProximity() {
    if (!_cinematicComplete || _game == null) return;

    final frame = _game?.query<Frame>().firstOrNull;
    if (frame != null && _game?.player != null) {
      final distance = frame.position.distanceTo(_game!.player!.position);
      final isNear = distance < 40 && !Frame.hasBeenViewed;

      if (isNear != _isNearFrame) {
        setState(() {
          _isNearFrame = isNear;
        });
      }
    }

    if (mounted) {
      Future.delayed(const Duration(milliseconds: 100), _checkFrameProximity);
    }
  }

  void _checkStairsCollision() {
    if (!_cinematicComplete || _game == null || _game?.player == null) return;

    if (_cluesFound == 3) {
      final playerX = _game!.player!.position.x / 16.0;
      final playerY = _game!.player!.position.y / 16.0;

      if (playerX >= 9 && playerX <= 12 && playerY >= 1 && playerY <= 6) {
        Navigator.of(context).pushReplacementNamed('/map2');
        return;
      }
    }

    if (mounted) {
      Future.delayed(const Duration(milliseconds: 100), _checkStairsCollision);
    }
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
              key: ValueKey(_cinematicComplete),
              map: WorldMapByTiled(WorldMapReader.fromAsset('tiled/map.json')),
              player: _cinematicComplete
                  ? Eliott(Vector2(16.0 * 10, 16.0 * 10))
                  : null,
              playerControllers: _cinematicComplete
                  ? [Joystick(directional: JoystickDirectional())]
                  : [],
              cameraConfig: CameraConfig(
                zoom: getZoomFromMaxVisibleTile(context, tileSize, 20),
                moveOnlyMapArea: false,
                initPosition: Vector2(tileSize * 10, tileSize * 10),
              ),
              backgroundColor: Colors.black,
              components: [
                Mother(Vector2(tileSize * 10, tileSize * 8)),
                Bottle(Vector2(tileSize * 3.5, tileSize * 15.25)),
                Frame(Vector2(tileSize * 17, tileSize * 10)),
              ],
              onReady: (game) {
                _game = game;
                if (_cinematicComplete) {
                  game.camera.moveToPlayerAnimated();
                }
              },
            ),

            if (_cinematicComplete && _isNearMother)
              Positioned(
                bottom: 150,
                right: 20,
                child: FloatingActionButton(
                  backgroundColor: Colors.white.withOpacity(0.9),
                  onPressed: () {
                    final mother = _game?.query<Mother>().firstOrNull;
                    if (mother != null && _game?.player != null) {
                      final distance = mother.position.distanceTo(
                        _game!.player!.position,
                      );
                      if (distance < 40 && !Mother.hasSpoken) {
                        mother.showDialogue();
                        setState(() {
                          _cluesFound++;
                          _isNearMother = false;
                        });
                      }
                    }
                  },
                  child: const Icon(Icons.chat, color: Colors.black),
                ),
              ),

            if (_cinematicComplete && _isNearBottle)
              Positioned(
                bottom: 150,
                right: 80,
                child: FloatingActionButton(
                  backgroundColor: Colors.amber.withOpacity(0.9),
                  onPressed: () {
                    final bottle = _game?.query<Bottle>().firstOrNull;
                    if (bottle != null && _game?.player != null) {
                      final distance = bottle.position.distanceTo(
                        _game!.player!.position,
                      );
                      if (distance < 40 && !Bottle.hasBeenPickedUp) {
                        bottle.showDialogue();
                        setState(() {
                          _cluesFound++;
                          _isNearBottle = false;
                        });
                      }
                    }
                  },
                  child: const Icon(Icons.visibility, color: Colors.black),
                ),
              ),

            if (_cinematicComplete && _isNearFrame)
              Positioned(
                bottom: 150,
                right: 140,
                child: FloatingActionButton(
                  backgroundColor: Colors.blue.withOpacity(0.9),
                  onPressed: () {
                    final frame = _game?.query<Frame>().firstOrNull;
                    if (frame != null && _game?.player != null) {
                      final distance = frame.position.distanceTo(
                        _game!.player!.position,
                      );
                      if (distance < 40 && !Frame.hasBeenViewed) {
                        frame.showPainting(context);
                        setState(() {
                          _cluesFound++;
                          _isNearFrame = false;
                        });
                      }
                    }
                  },
                  child: const Icon(Icons.image, color: Colors.black),
                ),
              ),

            if (_cinematicComplete)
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
                      const Icon(
                        Icons.lightbulb,
                        color: Colors.amber,
                        size: 20,
                      ),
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

            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 60,
              child: FadeTransition(
                opacity: Tween<double>(
                  begin: 1.0,
                  end: 0.0,
                ).animate(_letterboxFadeController),
                child: Container(color: Colors.black),
              ),
            ),

            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              height: 60,
              child: FadeTransition(
                opacity: Tween<double>(
                  begin: 1.0,
                  end: 0.0,
                ).animate(_letterboxFadeController),
                child: Container(color: Colors.black),
              ),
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
