import 'package:flutter/material.dart';

import '../l10n/strings.dart';
import '../services/directions_service.dart';

/// Button that opens Google Maps walking directions to [station].
class DirectionsButton extends StatelessWidget {
  final String station;
  final String? label;
  final bool filled;
  const DirectionsButton({
    super.key,
    required this.station,
    this.label,
    this.filled = false,
  });

  Future<void> _open(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final ok = await DirectionsService.openWalkingDirections(station);
    if (!ok) {
      messenger.showSnackBar(
        SnackBar(content: Text(tr('Could not open Google Maps'))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Text(
      label ?? tr('Get Directions'),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
    const icon = Icon(Icons.directions_rounded);
    return filled
        ? FilledButton.icon(
            onPressed: () => _open(context),
            icon: icon,
            label: text,
          )
        : OutlinedButton.icon(
            onPressed: () => _open(context),
            icon: icon,
            label: text,
          );
  }
}
