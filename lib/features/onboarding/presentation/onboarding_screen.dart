import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/router/routes.dart';
import '../../../core/storage/prefs_storage.dart';
import '../../../core/theme/nubi_motion.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/widgets/mascot_view.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_gradient_background.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;

  static const _pages = <_Page>[
    _Page(
      title: 'Hola, soy Nubi',
      body: 'Tu dinero no tiene por qué sentirse como un banco. '
          'Vamos a llevarlo juntos, sin estrés y sin letra pequeña.',
    ),
    _Page(

      icon: PhosphorIconsFill.chartPieSlice,
      tint: _PageTint.accent,
      title: 'Mira a dónde se va',
      body: 'Anota lo que entra y lo que sale, ponte topes por categoría '
          'y descubre en qué se te va el mes. Sin juicios.',
    ),
    _Page(
      icon: PhosphorIconsFill.arrowsClockwise,
      tint: _PageTint.primary,
      title: 'Lo de siempre, sin acordarte',
      body: 'El arriendo el 1, Netflix el 15. Lo creas una vez y te aviso '
          'cuando toque. Nada toca tu balance sin que digas que sí.',
    ),
  ];

  bool get _isLast => _page == _pages.length - 1;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await ref.read(prefsStorageProvider).markOnboardingSeen();
    if (!mounted) return;
    context.go(NubiRoutes.login);
  }

  void _next() {
    if (_isLast) {
      _finish();
      return;
    }
    _controller.nextPage(
      duration: NubiDuration.medium,
      curve: NubiCurves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NubiGradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: NubiSpace.sm),
                  child: TextButton(
                    onPressed: _finish,
                    child: Text(
                      'Saltar',
                      style: context.text.labelLarge
                          ?.copyWith(color: context.colors.onSurfaceVariant),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: _pages.length,
                  onPageChanged: (i) => setState(() => _page = i),
                  itemBuilder: (_, i) => _PageView(page: _pages[i]),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < _pages.length; i++)
                    AnimatedContainer(
                      duration: NubiDuration.fast,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: i == _page ? 22 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(NubiRadius.pill),
                        color: i == _page
                            ? context.colors.primary
                            : context.colors.outlineVariant,
                      ),
                    ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(NubiSpace.lg),
                child: NubiButton(
                  label: _isLast ? 'Empecemos' : 'Siguiente',
                  onPressed: _next,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum _PageTint { primary, accent }

class _Page {
  const _Page({required this.title, required this.body, this.icon, this.tint});

  final IconData? icon;
  final _PageTint? tint;
  final String title;
  final String body;
}

class _PageView extends StatelessWidget {
  const _PageView({required this.page});
  final _Page page;

  @override
  Widget build(BuildContext context) {
    final icon = page.icon;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: NubiSpace.xl),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(

            height: 176,
            child: Center(
              child: icon == null

                  ? const MascotView(
                      mood: MascotMood.hello,
                      size: 168,
                      animate: false,
                    )
                  : _IconMark(icon: icon, paint: page.tint!),
            ),
          ),
          const SizedBox(height: NubiSpace.xl),
          Text(
            page.title,
            textAlign: TextAlign.center,
            style: context.text.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,

              color: context.colors.onSurface,
            ),
          ),
          const SizedBox(height: NubiSpace.sm),
          Text(
            page.body,
            textAlign: TextAlign.center,
            style: context.text.bodyLarge?.copyWith(
              color: context.colors.onSurfaceVariant,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _IconMark extends StatelessWidget {
  const _IconMark({required this.icon, required this.paint});

  final IconData icon;
  final _PageTint paint;

  @override
  Widget build(BuildContext context) {
    final dark = context.isDark;
    final tint = switch (paint) {
      _PageTint.primary => context.nubi.brandFill,
      _PageTint.accent => context.nubi.accentInk,
    };

    return Container(
      width: 168,
      height: 168,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: tint.withValues(alpha: dark ? 0.10 : 0.06),
      ),
      child: Container(
        width: 108,
        height: 108,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: tint.withValues(alpha: dark ? 0.18 : 0.12),
        ),
        child: Icon(icon, size: 52, color: tint),
      ),
    );
  }
}