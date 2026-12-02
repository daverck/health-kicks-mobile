import 'package:material_ui/material_ui.dart';

import '../../core/localization/app_localizations.dart';
import '../../models/activity_detection_model.dart';
import '../../models/detection_event.dart';
import '../../models/hitl/hitl_detection_item.dart';
import '../../services/event_history_notifier.dart';
import '../../services/event_history_service.dart';
import '../../services/hitl/hitl_coordinator.dart';
import '../widgets/events/detection_event_detail_sheet.dart';
import '../widgets/events/detection_event_skeleton.dart';
import '../widgets/events/detection_filter_bar.dart';
import '../widgets/events/hitl_history_view.dart';
import '../widgets/events/unified_activity_card.dart';

export '../widgets/events/detection_event_card.dart';
export '../widgets/events/detection_event_detail_sheet.dart';
export '../widgets/events/detection_event_skeleton.dart';
export '../widgets/events/detection_filter_bar.dart';
export '../widgets/events/hitl_history_view.dart';
export '../widgets/events/unified_activity_card.dart';

/// Screen displaying the historical list of detected biomechanical events and alerts
/// with pagination, fast FilterChips, Pull-to-Refresh, bottom sheet inspection,
/// and integrated Human-in-the-Loop (HITL) mode switching.
class DetectionEventsHistoryScreen extends StatefulWidget {
  final EventHistoryNotifier? notifier;
  final EventHistoryService? service;
  final String? deviceId;
  final List<ActivityDetectionModel>? liveActivities;
  final Stream<ActivityDetectionModel>? activityStream;

  // Optional HITL coordination
  final HitlCoordinator? hitlCoordinator;
  final bool canUseHitl;
  final ValueChanged<bool>? onToggleHitl;
  final void Function(HitlDetectionItem item)? onConfirmHitl;

  const DetectionEventsHistoryScreen({
    super.key,
    this.notifier,
    this.service,
    this.deviceId,
    this.liveActivities,
    this.activityStream,
    this.hitlCoordinator,
    this.canUseHitl = false,
    this.onToggleHitl,
    this.onConfirmHitl,
  });

  @override
  State<DetectionEventsHistoryScreen> createState() => _DetectionEventsHistoryScreenState();
}

class _DetectionEventsHistoryScreenState extends State<DetectionEventsHistoryScreen> {
  late final EventHistoryNotifier _notifier;
  final ScrollController _scrollController = ScrollController();
  String? _selectedEventId;

  List<CategoryFilterOption> _buildFilters(AppLocalizations l10n) => [
        CategoryFilterOption(id: 'all', label: l10n.eventsFilterAll, icon: Icons.select_all_rounded),
        CategoryFilterOption(id: 'falls', label: l10n.eventsFilterFalls, icon: Icons.warning_amber_rounded),
        CategoryFilterOption(id: 'impacts', label: l10n.eventsFilterImpacts, icon: Icons.bolt_rounded),
        CategoryFilterOption(id: 'activity', label: l10n.eventsFilterActivity, icon: Icons.directions_walk_rounded),
      ];

  @override
  void initState() {
    super.initState();
    _notifier = widget.notifier ??
        EventHistoryNotifier(
          service: widget.service ?? EventHistoryService(),
          deviceId: widget.deviceId,
          liveActivities: widget.liveActivities,
          activityStream: widget.activityStream,
        );

    _scrollController.addListener(_onScroll);

    // Initial fetch from cloud
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _notifier.loadInitial();
    });
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    // Trigger next page when reaching 85% of list height
    if (currentScroll >= (maxScroll * 0.85)) {
      _notifier.loadMore();
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    if (widget.notifier == null) {
      _notifier.dispose();
    }
    super.dispose();
  }

  void _showEventDetails(BuildContext context, DetectionEvent event) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => DetectionEventDetailSheet(event: event),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = appLocalizationsOf(context);
    final listenables = <Listenable>[_notifier];
    if (widget.hitlCoordinator != null) {
      listenables.add(widget.hitlCoordinator!);
    }

    final isHitlActive = widget.canUseHitl && (widget.hitlCoordinator?.isHitlActive ?? false);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.eventsHistoryTitle),
      ),
      body: ListenableBuilder(
        listenable: Listenable.merge(listenables),
        builder: (context, _) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 0. Compact HITL Switch & Clear-all Header
              if (widget.canUseHitl && widget.hitlCoordinator != null) ...[
                HitlHistoryHeader(
                  coordinator: widget.hitlCoordinator!,
                  onToggleHitl: (val) async {
                    if (val) {
                      _notifier.clear();
                    }
                    widget.onToggleHitl?.call(val);
                    setState(() {});
                  },
                  onCleared: () => setState(() {}),
                ),
              ],

              // 1. Horizontal Category Filter Chips Bar (applies to both nominal and HITL items)
              DetectionFilterBar(
                filters: _buildFilters(l10n),
                selectedCategory: _notifier.selectedCategory,
                onSelected: (cat) => _notifier.setCategory(cat),
              ),

              // 2. Main Content Area (switches between HITL queue and Historical stream)
              Expanded(
                child: isHitlActive
                    ? HitlHistoryView(
                        coordinator: widget.hitlCoordinator!,
                        selectedCategory: _notifier.selectedCategory,
                        selectedEventId: _selectedEventId,
                        onSelectEvent: (id) => setState(() => _selectedEventId = id),
                        onConfirmHitl: (it) => widget.onConfirmHitl?.call(it),
                      )
                    : _buildHistoricalBody(theme),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHistoricalBody(ThemeData theme) {
    if (_notifier.isLoading && _notifier.events.isEmpty) {
      return _buildSkeletonLoader();
    }

    if (_notifier.errorMessage != null && _notifier.events.isEmpty) {
      return _buildErrorState(theme);
    }

    if (_notifier.isEmpty) {
      return _buildEmptyState(theme);
    }

    return RefreshIndicator(
      onRefresh: () => _notifier.refresh(),
      child: ListView.builder(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        itemCount: _notifier.events.length + (_notifier.hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= _notifier.events.length) {
            return const Padding(
              padding: EdgeInsets.all(16.0),
              child: Center(
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            );
          }

          final event = _notifier.events[index];
          final isSelected = _selectedEventId == event.id;

          return UnifiedActivityCard(
            key: ValueKey(event.id),
            event: event,
            isSelected: isSelected,
            onTap: () {
              setState(() {
                _selectedEventId = event.id;
              });
              _showEventDetails(context, event);
            },
          );
        },
      ),
    );
  }

  Widget _buildSkeletonLoader() {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(12.0),
      itemCount: 6,
      itemBuilder: (context, index) => const DetectionEventSkeletonCard(),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return RefreshIndicator(
      onRefresh: () => _notifier.refresh(),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(height: MediaQuery.of(context).size.height * 0.18),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primaryContainer.withValues(alpha: 0.4),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.event_busy_rounded,
                    size: 48,
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  appLocalizationsOf(context).eventsEmptyTitle,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32.0),
                  child: Text(
                    appLocalizationsOf(context).eventsEmptySubtitle,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.grey.shade600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(ThemeData theme) {
    return RefreshIndicator(
      onRefresh: () => _notifier.refresh(),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(height: MediaQuery.of(context).size.height * 0.18),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.cloud_off_rounded,
                  size: 48,
                  color: Colors.redAccent,
                ),
                const SizedBox(height: 16),
                Text(
                  appLocalizationsOf(context).eventsLoadErrorTitle,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Text(
                    _notifier.errorMessage ?? appLocalizationsOf(context).eventsLoadErrorFallback,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.grey.shade600,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () => _notifier.loadInitial(),
                  icon: const Icon(Icons.refresh_rounded),
                  label: Text(appLocalizationsOf(context).retry),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}