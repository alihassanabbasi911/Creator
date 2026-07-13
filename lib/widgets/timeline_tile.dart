import 'package:flutter/material.dart';

/// Reusable timeline tile for the video editor.
/// Represents a single clip or segment on the timeline.
class TimelineTile extends StatelessWidget {
  final String label;
  final Color color;
  final double widthFactor;
  final VoidCallback? onTap;

  const TimelineTile({
    super.key,
    required this.label,
    required this.color,
    this.widthFactor = 0.25,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 56,
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
        decoration: BoxDecoration(
          color: color.withOpacity(0.2),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color, width: 1.5),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Container(
                height: 3,
                width: 40,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A row of timeline tiles that represent the full video timeline
class TimelineTrack extends StatelessWidget {
  final List<TimelineTileData> tiles;

  const TimelineTrack({super.key, required this.tiles});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? const Color(0xFF2A2A3C)
            : const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: tiles.length,
        separatorBuilder: (_, __) => const SizedBox(width: 4),
        itemBuilder: (context, index) {
          final tile = tiles[index];
          return SizedBox(
            width: tile.width,
            child: TimelineTile(
              label: tile.label,
              color: tile.color,
              onTap: tile.onTap,
            ),
          );
        },
      ),
    );
  }
}

/// Data class for timeline tile configuration
class TimelineTileData {
  final String label;
  final Color color;
  final double width;
  final VoidCallback? onTap;

  const TimelineTileData({
    required this.label,
    required this.color,
    required this.width,
    this.onTap,
  });
}