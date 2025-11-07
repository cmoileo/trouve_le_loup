import 'package:flutter/material.dart';

class CreditsScreen extends StatefulWidget {
  const CreditsScreen({super.key});

  @override
  State<CreditsScreen> createState() => _CreditsScreenState();
}

class _CreditsScreenState extends State<CreditsScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;

  final List<String> _credits = [
    '',
    '',
    '',
    'Les Échos du Loup',
    '',
    'Une aventure de mystère et de souvenirs',
    '',
    '',
    'DÉVELOPPEMENT',
    'Léo & Nassim',
    '',
    '',
    'HISTOIRE',
    'Une histoire d\'enfance et de peurs',
    '',
    '',
    'MOTEUR DE JEU',
    'Flutter & Bonfire',
    '',
    '',
    'REMERCIEMENTS SPÉCIAUX',
    'À tous ceux qui croient aux souvenirs',
    'et aux mystères du passé',
    '',
    '',
    'MERCI DE JOUER',
    '',
    '',
    '© 2025',
    '',
    '',
    '',
    '',
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 45),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 1.0),
      end: const Offset(0.0, -5.0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.linear));

    _controller.forward();

    Future.delayed(const Duration(seconds: 48), () {
      if (mounted) {
        Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: () {
          Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
        },
        child: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF0F0F23), Color(0xFF000000)],
                ),
              ),
            ),

            SingleChildScrollView(
              child: ClipRect(
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: _credits.map((credit) {
                      final isTitle = credit == 'Les Échos du Loup';
                      final isCategory =
                          credit.contains('DÉVELOPPEMENT') ||
                          credit.contains('HISTOIRE') ||
                          credit.contains('MOTEUR') ||
                          credit.contains('REMERCIEMENTS') ||
                          credit.contains('MERCI');

                      return SizedBox(
                        height: isTitle ? 40 : 30,
                        child: Align(
                          alignment: Alignment.center,
                          child: Text(
                            credit,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: isTitle
                                  ? 24
                                  : isCategory
                                  ? 16
                                  : 14,
                              fontWeight: isTitle
                                  ? FontWeight.bold
                                  : isCategory
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                              letterSpacing: isTitle ? 2.0 : 0.5,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),

            const Positioned(
              bottom: 30,
              right: 30,
              child: Text(
                'Cliquez pour passer',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
