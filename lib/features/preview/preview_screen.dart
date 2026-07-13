import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/colors.dart';
import '../../../widgets/widgets.dart';

/// Full-screen immersive video preview screen.
class PreviewScreen extends ConsumerStatefulWidget {
  final String projectId;

  const PreviewScreen({super.key, required this.projectId});

  @override
  ConsumerState<PreviewScreen> createState() => _PreviewScreenState();
}

class _PreviewScreenState extends ConsumerState<PreviewScreen> {
  bool _isPlaying = false;
  bool _isLooping = false;
  bool _subtitlesOn = false;
  String _playbackSpeed = '1x';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        title: const SizedBox.shrink(),
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: Colors.white),
            onPressed: () {
              // TODO: Implement share functionality
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          // Full-screen video preview
          _buildVideoPreview(),

          // Bottom timeline panel
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _buildTimelinePanel(isDark),
          ),

          // Floating Export button
          Positioned(
            left: 0,
            right: 0,
            bottom: 120,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: ActionButton(
                label: 'Export Video',
                icon: Icons.download,
                variant: ActionButtonVariant.primary,
                onPressed: () =>
                    context.push('/export/${widget.projectId}'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Full-screen dark gradient video area with play button and info overlay.
  Widget _buildVideoPreview() {
    return GestureDetector(
      onTap: () => setState(() => _isPlaying = !_isPlaying),
      child: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.black, Color(0xFF212121)],
          ),
        ),
        child: Stack(
          children: [
            // Center play button with shadow
            Center(
              child: Container(
                height: 80,
                width: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.15),
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.4),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Icon(
                  _isPlaying ? Icons.pause : Icons.play_arrow,
                  size: 40,
                  color: Colors.white,
                ),
              ),
            ),

            // Bottom gradient overlay with video info
            Positioned(
              left: 0,
              right: 0,
              bottom: 200,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withOpacity(0.7),
                      Colors.transparent,
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Flutter Tutorial',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.95),
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '0:35',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Bottom panel with progress bar, time, and playback controls.
  Widget _buildTimelinePanel(bool isDark) {
    final panelColor = isDark ? AppColors.surfaceVariantDark : AppColors.surfaceVariantLight;
    final textColor = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return Container(
      decoration: BoxDecoration(
        color: panelColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Progress bar
          _buildProgressBar(),

          const SizedBox(height: 8),

          // Time display
          Text(
            '0:10 / 0:35',
            style: TextStyle(
              color: textColor,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 8),

          // Playback control icons
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildSmallIconButton(
                icon: Icons.loop,
                isActive: _isLooping,
                onTap: () => setState(() => _isLooping = !_isLooping),
              ),
              const SizedBox(width: 24),
              _buildSmallIconButton(
                icon: Icons.subtitles,
                isActive: _subtitlesOn,
                onTap: () => setState(() => _subtitlesOn = !_subtitlesOn),
              ),
              const SizedBox(width: 24),
              GestureDetector(
                onTap: _cycleSpeed,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _playbackSpeed,
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Custom progress bar showing ~30% completion with gradient fill.
  Widget _buildProgressBar() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          height: 4,
          width: constraints.maxWidth,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(2),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: 0.30,
            child: Container(
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        );
      },
    );
  }

  /// Small circular icon button with active state highlighting.
  Widget _buildSmallIconButton({
    required IconData icon,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.primary.withOpacity(0.15)
              : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 20,
          color: isActive ? AppColors.primary : AppColors.textTertiaryDark,
        ),
      ),
    );
  }

  /// Cycles through playback speed options.
  void _cycleSpeed() {
    const speeds = ['0.5x', '1x', '1.5x', '2x'];
    final currentIndex = speeds.indexOf(_playbackSpeed);
    setState(() {
      _playbackSpeed = speeds[(currentIndex + 1) % speeds.length];
    });
  }
}