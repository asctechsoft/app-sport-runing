import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_logger.dart';

/// Shared sanitizing logger; override in tests to capture output.
final loggerProvider = Provider<AppLogger>((ref) => AppLogger());
