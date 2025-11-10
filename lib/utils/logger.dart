import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';
import '../config/environment.dart';

enum LogLevel {
  debug,
  info,
  warning,
  error,
  critical,
}

class Logger {
  static const String _name = 'PromoDodo';
  static final List<LogEntry> _logs = [];
  static final List<Function(LogEntry)> _listeners = [];

  static bool get _shouldLog => EnvironmentConfig.enableLogging;

  /// Debug level logging
  static void debug(String message, {String? tag, Object? error, StackTrace? stackTrace}) {
    _log(LogLevel.debug, message, tag: tag, error: error, stackTrace: stackTrace);
  }

  /// Info level logging
  static void info(String message, {String? tag, Object? error, StackTrace? stackTrace}) {
    _log(LogLevel.info, message, tag: tag, error: error, stackTrace: stackTrace);
  }

  /// Warning level logging
  static void warning(String message, {String? tag, Object? error, StackTrace? stackTrace}) {
    _log(LogLevel.warning, message, tag: tag, error: error, stackTrace: stackTrace);
  }

  /// Error level logging
  static void error(String message, {String? tag, Object? error, StackTrace? stackTrace}) {
    _log(LogLevel.error, message, tag: tag, error: error, stackTrace: stackTrace);
  }

  /// Critical level logging
  static void critical(String message, {String? tag, Object? error, StackTrace? stackTrace}) {
    _log(LogLevel.critical, message, tag: tag, error: error, stackTrace: stackTrace);
  }

  /// Network request logging
  static void networkRequest(String method, String url, {Map<String, dynamic>? headers, dynamic body}) {
    if (!_shouldLog) return;

    final message = 'HTTP $method $url';
    final details = <String, dynamic>{
      'method': method,
      'url': url,
      if (headers != null) 'headers': headers,
      if (body != null) 'body': body,
    };

    _log(LogLevel.debug, message, tag: 'NETWORK_REQUEST', error: details);
  }

  /// Network response logging
  static void networkResponse(String method, String url, int statusCode, {dynamic body, Duration? duration}) {
    if (!_shouldLog) return;

    final message = 'HTTP $method $url -> $statusCode';
    final details = <String, dynamic>{
      'method': method,
      'url': url,
      'statusCode': statusCode,
      if (body != null) 'body': body,
      if (duration != null) 'duration': '${duration.inMilliseconds}ms',
    };

    final level = statusCode >= 400 ? LogLevel.error : LogLevel.debug;
    _log(level, message, tag: 'NETWORK_RESPONSE', error: details);
  }

  /// Performance logging
  static void performance(String operation, Duration duration, {String? tag, Map<String, dynamic>? metadata}) {
    if (!EnvironmentConfig.enablePerformanceMonitoring) return;

    final message = '$operation completed in ${duration.inMilliseconds}ms';
    final details = <String, dynamic>{
      'operation': operation,
      'duration_ms': duration.inMilliseconds,
      if (metadata != null) ...metadata,
    };

    _log(LogLevel.info, message, tag: tag ?? 'PERFORMANCE', error: details);
  }

  /// User action logging
  static void userAction(String action, {String? screen, Map<String, dynamic>? parameters}) {
    if (!EnvironmentConfig.enableUserTracking) return;

    final message = 'User action: $action';
    final details = <String, dynamic>{
      'action': action,
      if (screen != null) 'screen': screen,
      if (parameters != null) 'parameters': parameters,
      'timestamp': DateTime.now().toIso8601String(),
    };

    _log(LogLevel.info, message, tag: 'USER_ACTION', error: details);
  }

  /// Firebase operation logging
  static void firebase(String operation, {String? collection, String? document, Object? error}) {
    if (!_shouldLog) return;

    final message = 'Firebase: $operation';
    final details = <String, dynamic>{
      'operation': operation,
      if (collection != null) 'collection': collection,
      if (document != null) 'document': document,
      if (error != null) 'error': error.toString(),
    };

    final level = error != null ? LogLevel.error : LogLevel.debug;
    _log(level, message, tag: 'FIREBASE', error: details);
  }

  /// Authentication logging
  static void auth(String operation, {String? userId, Object? error}) {
    if (!_shouldLog) return;

    final message = 'Auth: $operation';
    final details = <String, dynamic>{
      'operation': operation,
      if (userId != null) 'userId': userId,
      if (error != null) 'error': error.toString(),
    };

    final level = error != null ? LogLevel.error : LogLevel.info;
    _log(level, message, tag: 'AUTH', error: details);
  }

  /// Navigation logging
  static void navigation(String from, String to, {Map<String, dynamic>? arguments}) {
    if (!_shouldLog) return;

    final message = 'Navigation: $from -> $to';
    final details = <String, dynamic>{
      'from': from,
      'to': to,
      if (arguments != null) 'arguments': arguments,
    };

    _log(LogLevel.debug, message, tag: 'NAVIGATION', error: details);
  }

  /// State change logging
  static void stateChange(String provider, String change, {dynamic oldValue, dynamic newValue}) {
    if (!_shouldLog) return;

    final message = 'State: $provider.$change';
    final details = <String, dynamic>{
      'provider': provider,
      'change': change,
      if (oldValue != null) 'oldValue': oldValue.toString(),
      if (newValue != null) 'newValue': newValue.toString(),
    };

    _log(LogLevel.debug, message, tag: 'STATE', error: details);
  }

  /// Core logging method
  static void _log(LogLevel level, String message, {String? tag, Object? error, StackTrace? stackTrace}) {
    if (!_shouldLog && level != LogLevel.critical) return;

    final logEntry = LogEntry(
      level: level,
      message: message,
      tag: tag,
      error: error,
      stackTrace: stackTrace,
      timestamp: DateTime.now(),
    );

    // Store log entry
    _logs.add(logEntry);
    if (_logs.length > 1000) {
      _logs.removeAt(0); // Keep only last 1000 logs
    }

    // Notify listeners
    for (final listener in _listeners) {
      try {
        listener(logEntry);
      } catch (e) {
        // Ignore listener errors
      }
    }

    // Console output
    _outputToConsole(logEntry);

    // Developer log
    if (kDebugMode) {
      developer.log(
        message,
        time: logEntry.timestamp,
        level: _getLevelValue(level),
        name: tag ?? _name,
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// Output log to console with colors
  static void _outputToConsole(LogEntry entry) {
    if (!kDebugMode) return;

    final timestamp = entry.timestamp.toIso8601String();
    final level = entry.level.name.toUpperCase().padRight(8);
    final tag = entry.tag != null ? '[${entry.tag}] ' : '';
    final message = '$timestamp $level $tag${entry.message}';

    switch (entry.level) {
      case LogLevel.debug:
        debugPrint('🔍 $message');
        break;
      case LogLevel.info:
        debugPrint('ℹ️  $message');
        break;
      case LogLevel.warning:
        debugPrint('⚠️  $message');
        break;
      case LogLevel.error:
        debugPrint('❌ $message');
        break;
      case LogLevel.critical:
        debugPrint('🚨 $message');
        break;
    }

    if (entry.error != null) {
      debugPrint('   Error: ${entry.error}');
    }

    if (entry.stackTrace != null && entry.level.index >= LogLevel.error.index) {
      debugPrint('   Stack: ${entry.stackTrace}');
    }
  }

  /// Get developer log level value
  static int _getLevelValue(LogLevel level) {
    switch (level) {
      case LogLevel.debug:
        return 500;
      case LogLevel.info:
        return 800;
      case LogLevel.warning:
        return 900;
      case LogLevel.error:
        return 1000;
      case LogLevel.critical:
        return 1200;
    }
  }

  /// Add a log listener
  static void addListener(Function(LogEntry) listener) {
    _listeners.add(listener);
  }

  /// Remove a log listener
  static void removeListener(Function(LogEntry) listener) {
    _listeners.remove(listener);
  }

  /// Get all logs
  static List<LogEntry> get logs => List.unmodifiable(_logs);

  /// Get logs by level
  static List<LogEntry> getLogsByLevel(LogLevel level) {
    return _logs.where((log) => log.level == level).toList();
  }

  /// Get logs by tag
  static List<LogEntry> getLogsByTag(String tag) {
    return _logs.where((log) => log.tag == tag).toList();
  }

  /// Clear all logs
  static void clearLogs() {
    _logs.clear();
  }

  /// Export logs as string
  static String exportLogs() {
    final buffer = StringBuffer();
    buffer.writeln('=== PROMO DODO LOGS ===');
    buffer.writeln('Generated: ${DateTime.now().toIso8601String()}');
    buffer.writeln('Environment: ${EnvironmentConfig.current}');
    buffer.writeln('Total Logs: ${_logs.length}');
    buffer.writeln('');

    for (final log in _logs) {
      buffer.writeln(log.toString());
    }

    return buffer.toString();
  }

  /// Filter logs by time range
  static List<LogEntry> getLogsByTimeRange(DateTime start, DateTime end) {
    return _logs.where((log) =>
      log.timestamp.isAfter(start) && log.timestamp.isBefore(end)
    ).toList();
  }

  /// Get recent logs (last N entries)
  static List<LogEntry> getRecentLogs([int count = 50]) {
    final start = _logs.length - count;
    return _logs.sublist(start < 0 ? 0 : start);
  }

  /// Log performance wrapper
  static Future<T> logPerformance<T>(String operation, Future<T> Function() function, {String? tag}) async {
    final stopwatch = Stopwatch()..start();
    try {
      final result = await function();
      stopwatch.stop();
      performance(operation, stopwatch.elapsed, tag: tag);
      return result;
    } catch (error, stackTrace) {
      stopwatch.stop();
      Logger.error('Performance operation failed: $operation',
        tag: tag ?? 'PERFORMANCE',
        error: error,
        stackTrace: stackTrace
      );
      rethrow;
    }
  }
}

class LogEntry {
  final LogLevel level;
  final String message;
  final String? tag;
  final Object? error;
  final StackTrace? stackTrace;
  final DateTime timestamp;

  const LogEntry({
    required this.level,
    required this.message,
    this.tag,
    this.error,
    this.stackTrace,
    required this.timestamp,
  });

  @override
  String toString() {
    final buffer = StringBuffer();
    buffer.write('${timestamp.toIso8601String()} ');
    buffer.write('[${level.name.toUpperCase()}] ');
    if (tag != null) buffer.write('[$tag] ');
    buffer.write(message);

    if (error != null) {
      buffer.write(' | Error: $error');
    }

    return buffer.toString();
  }

  Map<String, dynamic> toJson() {
    return {
      'level': level.name,
      'message': message,
      'tag': tag,
      'error': error?.toString(),
      'stackTrace': stackTrace?.toString(),
      'timestamp': timestamp.toIso8601String(),
    };
  }
}