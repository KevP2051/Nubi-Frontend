import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

enum MascotMood { hello, happy, worried, thinking, celebrating, sad }

class MascotView extends StatelessWidget {
  const MascotView({
    super.key,
    this.mood = MascotMood.happy,
    this.size = 160,
    this.animate = true,
  });

  final MascotMood mood;
  final double size;
  final bool animate;

  static const _assetForMood = <MascotMood, String>{
    MascotMood.hello: 'assets/mascot/nubi-hello.png',
    MascotMood.happy: 'assets/mascot/nubi-happy.png',
    MascotMood.worried: 'assets/mascot/nubi-worried.png',
    MascotMood.thinking: 'assets/mascot/nubi-thinking.png',
    MascotMood.celebrating: 'assets/mascot/nubi-celebrating.png',
    MascotMood.sad: 'assets/mascot/nubi-sad.png',
  };

  static const cloudSceneAsset = 'assets/mascot/nubi-floating-on-cloud.PNG';

  @override
  Widget build(BuildContext context) {
    final image = Image.asset(
      _assetForMood[mood]!,
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (context, _, _) => SizedBox(width: size, height: size),
    );

    if (!animate) return image;

    return image.animate(onPlay: (c) => c.repeat(reverse: true)).moveY(
          begin: 0,
          end: -8,
          duration: const Duration(milliseconds: 1800),
          curve: Curves.easeInOut,
        );
  }
}