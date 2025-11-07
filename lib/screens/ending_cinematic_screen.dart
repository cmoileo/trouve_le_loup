import 'package:flutter/material.dart';
import 'package:bonfire/bonfire.dart';
import '../components/eliott.dart';
import '../components/mother.dart';
import '../components/father.dart';

class EndingCinematicScreen extends StatefulWidget {
  const EndingCinematicScreen({super.key});

  @override
  State<EndingCinematicScreen> createState() => _EndingCinematicScreenState();
}

class _EndingCinematicScreenState extends State<EndingCinematicScreen> {
  bool _showBlueFilter = false;
  bool _showLetterbox = false;
  int _currentDialogueIndex = 0;
  bool _dialogueStarted = false;

  final List<Map<String, String>> _dialogues = [
    {
      'speaker': 'Mère',
      'text': 'Je t\'avais dit de ne pas revenir, vas-t\'en !',
    },
    {
      'speaker': 'Père',
      'text': '*burp* attends... je peux tout t\'expliquer *burp*',
    },
    {
      'speaker': 'Mère',
      'text':
          'Arrête, tu me fais peur... Eliott vas te cacher, le loup est de retour.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _startCinematic();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _startCinematic() {
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _showBlueFilter = true;
          _showLetterbox = true;
        });
        _startDialogue();
      }
    });
  }

  void _startDialogue() {
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted) {
        setState(() {
          _dialogueStarted = true;
        });
        _showNextDialogue();
      }
    });
  }

  void _showNextDialogue() {
    if (_currentDialogueIndex >= _dialogues.length) {
      _endCinematic();
      return;
    }

    final dialogue = _dialogues[_currentDialogueIndex];

    TalkDialog.show(
      context,
      [
        Say(
          text: [
            TextSpan(
              text: '${dialogue['speaker']} - ${dialogue['text']}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
      onClose: () {
        _currentDialogueIndex++;
        if (_currentDialogueIndex < _dialogues.length) {
          Future.delayed(const Duration(milliseconds: 500), _showNextDialogue);
        } else {
          _endCinematic();
        }
      },
    );
  }

  void _endCinematic() {
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted) {
        Navigator.of(context).pushReplacementNamed('/credits');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.black,
        child: Stack(
          children: [
            BonfireWidget(
              map: WorldMapByTiled(
                WorldMapReader.fromAsset('tiled/Interior.json'),
              ),
              player: Eliott(Vector2(160, 160)),
              playerControllers: [],
              cameraConfig: CameraConfig(
                zoom: 3.0,
                moveOnlyMapArea: false,
                initPosition: Vector2(160, 160),
              ),
              backgroundColor: Colors.black,
              components: [
                Mother(Vector2(120, 120)),
                Father(Vector2(200, 120)),
              ],
              onReady: (game) {},
            ),

            if (_showBlueFilter) Container(color: Colors.blue.withOpacity(0.3)),

            if (_showLetterbox) ...[
              Container(height: 80, color: Colors.black),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(height: 80, color: Colors.black),
              ),
            ],

            if (_dialogueStarted)
              const Positioned(
                top: 40,
                left: 20,
                child: Text(
                  'Cinématique de fin',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
