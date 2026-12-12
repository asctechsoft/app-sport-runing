import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

import '../../../core/logging/logger_provider.dart';
import '../../../l10n/app_localizations.dart';

/// Creates the player for an asset. Overridable so tests need no platform video support.
typedef OnboardingPlayerFactory = VideoPlayerController Function(String asset);

final onboardingPlayerFactoryProvider = Provider<OnboardingPlayerFactory>(
  (ref) => VideoPlayerController.asset,
);

/// One onboarding illustration (local asset, plays offline, muted, looping while visible).
/// Owns its player: created on show, paused when off-screen, disposed with the widget.
/// If the file is missing or cannot be decoded, [fallback] is shown and the page keeps working.
class OnboardingVideo extends ConsumerStatefulWidget {
  const OnboardingVideo({
    super.key,
    required this.asset,
    required this.active,
    required this.fallback,
  });

  final String asset;
  final bool active;
  final Widget fallback;

  @override
  ConsumerState<OnboardingVideo> createState() => _OnboardingVideoState();
}

class _OnboardingVideoState extends ConsumerState<OnboardingVideo> {
  VideoPlayerController? _controller;
  bool _failed = false;
  bool _disposed = false;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    VideoPlayerController? c;
    try {
      c = ref.read(onboardingPlayerFactoryProvider)(widget.asset);
      // A player that never reports ready must not leave the page blank forever.
      await c.initialize().timeout(const Duration(seconds: 8));
      if (_disposed) {
        await c.dispose();
        return;
      }
      await c.setLooping(true);
      await c.setVolume(0);
      _controller = c;
      if (widget.active) await c.play();
      if (mounted) setState(() {});
    } on Object catch (e) {
      // Missing asset, codec problem or no platform support: show the static fallback.
      if (_disposed) {
        c?.dispose().ignore();
        return;
      }
      ref
          .read(loggerProvider)
          .warning(
            'Onboarding video unavailable: ${widget.asset} (${e.runtimeType})',
          );
      if (mounted) setState(() => _failed = true);
      // Release the player without waiting on it: a broken player may never answer.
      c?.dispose().ignore();
    }
  }

  @override
  void didUpdateWidget(OnboardingVideo old) {
    super.didUpdateWidget(old);
    final c = _controller;
    if (c == null || old.active == widget.active) return;
    widget.active ? c.play() : c.pause();
  }

  @override
  void dispose() {
    _disposed = true;
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = _controller;
    if (_failed) {
      return Semantics(
        label: AppLocalizations.of(context).onboardingVideoFallback,
        child: widget.fallback,
      );
    }
    if (c == null || !c.value.isInitialized) return widget.fallback;
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: AspectRatio(
        aspectRatio: c.value.aspectRatio,
        child: VideoPlayer(c),
      ),
    );
  }
}
