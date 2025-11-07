import 'package:find_the_wolf/screens/game_screen.dart';
import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/login_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/intro_cinematic_screen.dart';
import '../screens/post_intro_cinematic_screen.dart';
import '../screens/map2_screen.dart';
import '../screens/map3_screen.dart';
import '../screens/ending_cinematic_screen.dart';
import '../screens/credits_screen.dart';

class AppRoutes {
  static const home = '/';
  static const login = '/login';
  static const profile = '/profile';
  static const game = '/game';
  static const introCinematic = '/intro';
  static const postIntroCinematic = '/post-intro';
  static const map2 = '/map2';
  static const map3 = '/map3';
  static const endingCinematic = '/ending';
  static const credits = '/credits';

  static Map<String, WidgetBuilder> get routes => {
    home: (context) => const HomeScreen(),
    login: (context) => const LoginScreen(),
    profile: (context) => const ProfileScreen(),
    game: (context) => const GameScreen(),
    introCinematic: (context) => const IntroCinematicScreen(),
    postIntroCinematic: (context) => const PostIntroCinematicScreen(),
    map2: (context) => const Map2Screen(),
    map3: (context) => const Map3Screen(),
    endingCinematic: (context) => const EndingCinematicScreen(),
    credits: (context) => const CreditsScreen(),
  };
}
