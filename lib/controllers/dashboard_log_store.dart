import 'package:material_ui/material_ui.dart';

import '../models/log_entry_model.dart';

/// In-memory store for gateway diagnostic log entries and tag color mapping.
class DashboardLogStore {
  final List<LogEntry> _entries = [];

  /// Mutable view of stored log entries (preserved for existing UI bindings).
  List<LogEntry> get entries => _entries;

  /// Appends a timestamped [LogEntry] using [color] or the default tag color.
  void add(String tag, String message, {Color? color}) {
    _entries.add(
      LogEntry(
        timestamp: DateTime.now(),
        tag: tag,
        message: message,
        color: color ?? colorForTag(tag),
      ),
    );
  }

  /// Removes all recorded log entries.
  void clear() {
    _entries.clear();
  }

  /// Resolves the badge color associated with a gateway log [tag].
  static Color colorForTag(String tag) {
    switch (tag) {
      case 'UI':
        return Colors.blueGrey;
      case 'BLE':
        return Colors.blue;
      case 'MQTT':
        return Colors.teal;
      case 'CONFIG':
        return Colors.cyan;
      case 'ACTIVITY':
        return Colors.orange;
      case 'FALL_ALERT':
        return Colors.deepOrange;
      case 'BURST':
      case 'CRC32':
        return Colors.purple;
      case 'HAPTIC':
        return Colors.amber;
      case 'STUDIO':
        return Colors.indigo;
      case 'GATEWAY':
        return Colors.green;
      case 'ERROR':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
