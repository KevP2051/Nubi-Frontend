import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/nubi_colors.dart';
import '../../core/theme/nubi_motion.dart';
import '../../core/theme/nubi_semantics.dart';
import '../../core/theme/nubi_tokens.dart';
import '../../core/widgets/nubi_gradient_background.dart';
import '../auth/data/auth_repository.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _bootstrap());
  }

  Future<void> _bootstrap() async {
    await ref.read(authRepositoryProvider).restoreSession();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NubiGradientBackground(

        backdrop: NubiBackdrop.blobs,
        child: SafeArea(
          child: Column(
            children: [

              const Spacer(flex: 5),
              Animate(
                effects: const [
                  FadeEffect(duration: NubiDuration.slow),
                  ScaleEffect(
                    begin: Offset(0.94, 0.94),
                    end: Offset(1, 1),
                    duration: NubiDuration.slow,
                    curve: Curves.easeOutCubic,
                  ),
                ],
                child: Image.asset(
                  'assets/logo/logo.png',
                  width: 200,

                  semanticLabel: 'Nubi',

                  errorBuilder: (context, _, _) => Text(
                    'nubi',
                    style: context.text.displaySmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      letterSpacing: -1,
                    ),
                  ),
                ),
              ),
              const Spacer(flex: 4),
              const _LoadingBar()
                  .animate()
                  .fadeIn(duration: NubiDuration.slow, delay: NubiDuration.medium),
              const SizedBox(height: NubiSpace.xxxl),
            ],
          ),
        ),
      ),
    );
  }
}

class _LoadingBar extends StatefulWidget {
  const _LoadingBar();

  @override
  State<_LoadingBar> createState() => _LoadingBarState();
}

class _LoadingBarState extends State<_LoadingBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  static const _width = 132.0;
  static const _height = 4.0;

  static const _segment = 0.42;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !context.reduceMotion) _controller.repeat();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final track = context.colors.onSurface.withValues(alpha: 0.08);

    return Semantics(
      label: 'Cargando',
      child: ClipRRect(
        borderRadius: BorderRadius.circular(_height),
        child: SizedBox(
          width: _width,
          height: _height,
          child: Stack(
            children: [
              Positioned.fill(child: ColoredBox(color: track)),
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  const segmentWidth = _width * _segment;

                  final travel = _width + segmentWidth;
                  final x = -segmentWidth +
                      travel * Curves.easeInOut.transform(_controller.value);
                  return Positioned(
                    left: x,
                    top: 0,
                    bottom: 0,
                    width: segmentWidth,
                    child: child!,
                  );
                },
                child: const DecoratedBox(
                  decoration: BoxDecoration(gradient: NubiColors.gradientPrimary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}