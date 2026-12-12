import 'package:flutter/foundation.dart';

/// Application logger that removes data which must never reach logs:
/// raw GPS coordinates, e-mail addresses and long opaque tokens
/// (see .claude/rules/security.md and NFR-PR-04).
class AppLogger {
  AppLogger({void Function(String line)? sink}) : _sink = sink ?? debugPrint;

  final void Function(String line) _sink;

  static final RegExp _coordinate = RegExp(r'-?\d{1,3}\.\d{4,}');
  static final RegExp _email = RegExp(r'[\w.+-]+@[\w-]+(\.[\w-]+)+');
  static final RegExp _token = RegExp(r'[A-Za-z0-9_\-]{32,}');

  /// Returns [input] with coordinates, e-mail addresses and long tokens redacted.
  static String sanitize(String input) {
    return input
        .replaceAll(_email, '<email>')
        .replaceAll(_token, '<token>')
        .replaceAll(_coordinate, '<coord>');
  }

  void info(String message) => _sink('[I] ${sanitize(message)}');

  void warning(String message) => _sink('[W] ${sanitize(message)}');

  void error(String message, [Object? error, StackTrace? stackTrace]) {
    final details = error == null ? '' : ' | ${sanitize(error.toString())}';
    _sink('[E] ${sanitize(message)}$details');
    if (stackTrace != null) {
      _sink(sanitize(stackTrace.toString()));
    }
  }
}
