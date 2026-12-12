import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../data/preferences/settings_providers.dart';
import '../../../shared/widgets/app_logo.dart';

/// SCR-01. Shows the logo and routes on as soon as preferences are available
/// (already loaded before the first frame), so it never blocks the user.
/// Routing to an unfinished session (SCR-18) is added with session recovery (B3-T12).
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final done = ref.read(onboardingCompletedProvider);
      context.go(done ? '/home' : '/onboarding');
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: AppLogo()));
  }
}
