
import 'package:flutter/material.dart';
import 'package:makeyourtripapp/NetWork/ApiCalling/train_api.dart';
import '../Model/TrainModel/train_rout_response.dart';

class TrainRouteScreen extends StatefulWidget {
  final String trainNumber;
  final String from;
  final String to;

  const TrainRouteScreen({
    super.key,
    required this.trainNumber,
    required this.from,
    required this.to,
  });

  @override
  State<TrainRouteScreen> createState() => _TrainRouteScreenState();
}

class _TrainRouteScreenState extends State<TrainRouteScreen> {
  TrainRouteResponse? _route;
  bool _isLoading = true;
  String? _errorMessage;
  bool _showAllStops = true;

  @override
  void initState() {
    super.initState();
    _fetchRoute();
  }

  Future<void> _fetchRoute() async {
    if (!mounted) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // Apne API function ke actual parameters ke according adjust karein.
      final response = await TrainApi.searchTrainRoute(
        widget.from,
        widget.to,
        widget.trainNumber,
      );

      if (!mounted) return;

      setState(() {
        _route = response;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = 'Unable to load train route. Please try again. $e';
        _isLoading = false;
      });
    }
  }

  String _formatHalt(int minutes) {
    if (minutes <= 0) return 'No halt';

    final hours = minutes ~/ 60;
    final remainingMinutes = minutes % 60;

    if (hours > 0 && remainingMinutes > 0) {
      return '${hours}h ${remainingMinutes}m';
    }
    if (hours > 0) return '${hours}h';
    return '${remainingMinutes} min';
  }

  String _formatTime(String value) {
    final time = value.trim();

    if (time.isEmpty ||
        time == '-' ||
        time.toLowerCase() == 'null') {
      return '—';
    }

    return time;
  }

  String? _stationName(TrainStop stop) {
    final name = stop.name?.trim() ??"";
    return name.isEmpty ? stop.code : name;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: scheme.surface,
      appBar: AppBar(
        title: const Text(
          'Train Route',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: scheme.surface,
        actions: [
          IconButton(
            tooltip: 'Refresh route',
            onPressed: _isLoading ? null : _fetchRoute,
            icon: const Icon(Icons.refresh_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: _buildBody(theme),
      ),
    );
  }

  Widget _buildBody(ThemeData theme) {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_errorMessage != null) {
      return _buildMessage(
        theme: theme,
        icon: Icons.cloud_off_rounded,
        title: 'Route unavailable',
        message: _errorMessage!,
        buttonText: 'Try Again',
        onPressed: _fetchRoute,
      );
    }

    final route = _route;

    if (route == null || route.stops.isEmpty) {
      return _buildMessage(
        theme: theme,
        icon: Icons.route_rounded,
        title: 'No route found',
        message: 'No station details are available for this train.',
        buttonText: 'Retry',
        onPressed: _fetchRoute,
      );
    }

    return RefreshIndicator(
      onRefresh: _fetchRoute,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          _buildTrainHeader(route, theme),
          const SizedBox(height: 8),
          _buildRouteHeading(route, theme),
          const SizedBox(height: 8),
          _buildRouteTimeline(route, theme),
        ],
      ),
    );
  }

  Widget _buildTrainHeader(
      TrainRouteResponse route,
      ThemeData theme,
      ) {
    final scheme = theme.colorScheme;
    final stops = route.stops;

    final firstStop = stops.first;
    final lastStop = stops.last;

    final startCode = route.boardCode != null && route.boardCode!.isNotEmpty
        ? route.boardCode
        : firstStop.code;

    final endCode = route.leaveCode != null &&  route.leaveCode!.isNotEmpty
        ? route.leaveCode
        : lastStop.code;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            scheme.primary,
            Color.lerp(scheme.primary, scheme.tertiary, 0.5)!,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.train_rounded,
                  color: Colors.white,
                  size: 30,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      route.name ??"",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Train No. ${route.number}',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.85),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _headerStation(
                  startCode ??"",
                  _stationName(firstStop) ?? "",
                  CrossAxisAlignment.start,
                  theme,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Icon(
                  Icons.arrow_forward_rounded,
                  color: Colors.white.withValues(alpha: 0.9),
                  size: 25,
                ),
              ),
              Expanded(
                child: _headerStation(
                  endCode ??"",
                  _stationName(lastStop) ??"",
                  CrossAxisAlignment.end,
                  theme,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.location_on_outlined,
                  color: Colors.white,
                  size: 19,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${stops.length} stations on this route',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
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

  Widget _headerStation(
      String code,
      String name,
      CrossAxisAlignment alignment,
      ThemeData theme,
      ) {
    return Column(
      crossAxisAlignment: alignment,
      children: [
        Text(
          code,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.headlineMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          textAlign: alignment == CrossAxisAlignment.end
              ? TextAlign.end
              : TextAlign.start,
          style: theme.textTheme.bodySmall?.copyWith(
            color: Colors.white.withValues(alpha: 0.85),
          ),
        ),
      ],
    );
  }

  Widget _buildRouteHeading(
      TrainRouteResponse route,
      ThemeData theme,
      ) {
    final scheme = theme.colorScheme;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Route & Stops',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Complete station information',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        TextButton.icon(
          onPressed: () {
            setState(() => _showAllStops = !_showAllStops);
          },
          icon: Icon(
            _showAllStops
                ? Icons.unfold_less_rounded
                : Icons.unfold_more_rounded,
          ),
          label: Text(_showAllStops ? 'Collapse' : 'Expand'),
        ),
      ],
    );
  }

  Widget _buildRouteTimeline(
      TrainRouteResponse route,
      ThemeData theme,
      ) {
    final stops = route.stops;
    final visibleStops = _showAllStops
        ? stops
        : stops.take(2).toList();

    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(
          color: theme.colorScheme.outlineVariant
              .withValues(alpha: 0.6),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 20, 14, 8),
        child: Column(
          children: [
            for (int i = 0; i < visibleStops.length; i++)
              _buildStopItem(
                visibleStops[i],
                i,
                stops.length,
                i < visibleStops.length - 1,
                theme,
              ),
            if (!_showAllStops && stops.length > 2)
              Padding(
                padding: const EdgeInsets.only(
                  left: 42,
                  bottom: 12,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () {
                      setState(() => _showAllStops = true);
                    },
                    icon: const Icon(Icons.add_road_rounded),
                    label: Text(
                      'Show ${stops.length - 2} more stops',
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStopItem(
      TrainStop stop,
      int index,
      int totalStops,
      bool showConnector,
      ThemeData theme,
      ) {
    final scheme = theme.colorScheme;

    final isFirst = index == 0;
    final isLast = index == totalStops - 1;

    final isBoarding = stop.boarding || isFirst;
    final isAlighting = stop.alighting || isLast;

    final Color markerColor = isBoarding
        ? Colors.green
        : isAlighting
        ? scheme.error
        : scheme.primary;

    final markerIcon = isBoarding
        ? Icons.trip_origin_rounded
        : isAlighting
        ? Icons.location_on_rounded
        : Icons.circle;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 34,
            child: Column(
              children: [
                const SizedBox(height: 3),
                Icon(
                  markerIcon,
                  color: markerColor,
                  size: isFirst || isLast ? 23 : 15,
                ),
                if (showConnector)
                  Expanded(
                    child: Container(
                      width: 2,
                      constraints: const BoxConstraints(
                        minHeight: 20,
                      ),
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: scheme.outlineVariant,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        _stationName(stop) ??"",
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (stop.boarding)
                        _stationBadge(
                          'Boarding',
                          Colors.green,
                          theme,
                        ),
                      if (stop.alighting)
                        _stationBadge(
                          'Alighting',
                          scheme.error,
                          theme,
                        ),
                      if (!stop.boarding &&
                          !stop.alighting &&
                          isFirst)
                        _stationBadge(
                          'Start',
                          Colors.green,
                          theme,
                        ),
                      if (!stop.boarding &&
                          !stop.alighting &&
                          isLast)
                        _stationBadge(
                          'End',
                          scheme.error,
                          theme,
                        ),
                    ],
                  ),
                  //const SizedBox(height: 4),
                  Text(
                    '${stop.code} · Stop ${stop.sequence}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  //const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: _timeInfo(
                          'ARRIVAL',
                          _formatTime(stop.arrival ??""),
                          Icons.login_rounded,
                          theme,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _timeInfo(
                          'DEPARTURE',
                          _formatTime(stop.departure ??""),
                          Icons.logout_rounded,
                          theme,
                        ),
                      ),
                    ],
                  ),
                  //const SizedBox(height: 12),
                  Wrap(
                    spacing: 4,
                    runSpacing: 4,
                    children: [
                      _detailChip(
                        Icons.calendar_today_rounded,
                        'Day ${stop.day}',
                        theme,
                      ),
                      _detailChip(
                        Icons.route_rounded,
                        '${stop.distanceKm} km',
                        theme,
                      ),
                      _detailChip(
                        Icons.hourglass_bottom_rounded,
                        _formatHalt(stop.haltMinutes),
                        theme,
                      ),
                      if (stop.platform != null  && stop.platform!.trim().isNotEmpty &&
                          stop.platform?.trim() != '-')
                        _detailChip(
                          Icons.meeting_room_outlined,
                          'Platform ${stop.platform}',
                          theme,
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _stationBadge(
      String text,
      Color color,
      ThemeData theme,
      ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: theme.textTheme.labelSmall?.copyWith(
          color: color,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _timeInfo(
      String label,
      String time,
      IconData icon,
      ThemeData theme,
      ) {
    final scheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest
            .withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 14,
                color: scheme.primary,
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            time,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _detailChip(
      IconData icon,
      String text,
      ThemeData theme,
      ) {
    final scheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 7,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: scheme.outlineVariant.withValues(alpha: 0.6),
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 14,
            color: scheme.onSurfaceVariant,
          ),
          const SizedBox(width:2),
          Text(
            text,
            style: theme.textTheme.labelSmall?.copyWith(
              color: scheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessage({
    required ThemeData theme,
    required IconData icon,
    required String title,
    required String message,
    required String buttonText,
    required VoidCallback onPressed,
  }) {
    final scheme = theme.colorScheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: scheme.onPrimaryContainer,
                size: 46,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: onPressed,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(buttonText),
            ),
          ],
        ),
      ),
    );
  }
}
