import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../data/preferences/settings_providers.dart';
import '../../../l10n/app_localizations.dart';
import 'onboarding_video.dart';

/// SCR-02..04. Three pages with Continue / Skip / Get started and page dots.
/// The 6-second illustration videos are not wired yet (asset management and video playback
/// are decided later); each page shows the specified fallback content (icon, title, text).
/// Texts are drafts: video content is unconfirmed (RE-13) and layout is not approved (G-22).
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;

  static const _pageCount = 3;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await ref.read(onboardingCompletedProvider.notifier).complete();
    if (mounted) context.go('/home');
  }

  void _next() {
    _controller.nextPage(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final pages = [
      (Icons.directions_run, l10n.onboarding1Title, l10n.onboarding1Body),
      (Icons.lock_outline, l10n.onboarding2Title, l10n.onboarding2Body),
      (Icons.flag_outlined, l10n.onboarding3Title, l10n.onboarding3Body),
    ];
    final last = _page == _pageCount - 1;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: last
                  ? const SizedBox(height: 48)
                  : TextButton(
                      onPressed: _finish,
                      child: Text(l10n.onboardingSkip),
                    ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pageCount,
                onPageChanged: (i) => setState(() => _page = i),
                itemBuilder: (context, i) => _OnboardingPage(
                  asset: 'assets/videos/onboarding_${i + 1}.mp4',
                  active: i == _page,
                  icon: pages[i].$1,
                  title: pages[i].$2,
                  body: pages[i].$3,
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < _pageCount; i++)
                  AnimatedContainer(
                    key: ValueKey('dot_$i'),
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: i == _page ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == _page
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.outlineVariant,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: last ? _finish : _next,
                  child: Text(
                    last ? l10n.onboardingStart : l10n.onboardingNext,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({
    required this.asset,
    required this.active,
    required this.icon,
    required this.title,
    required this.body,
  });

  final String asset;
  final bool active;
  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Flexible(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 320),
              child: OnboardingVideo(
                asset: asset,
                active: active,
                fallback: CircleAvatar(
                  radius: 72,
                  backgroundColor: scheme.surfaceContainerHighest,
                  child: Icon(icon, size: 72, color: scheme.primary),
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
          Text(
            title,
            textAlign: TextAlign.center,
            style: textTheme.headlineSmall,
          ),
          const SizedBox(height: 12),
          Text(body, textAlign: TextAlign.center, style: textTheme.bodyLarge),
        ],
      ),
    );
  }
}
