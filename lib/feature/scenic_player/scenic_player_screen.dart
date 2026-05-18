import 'dart:async';
import 'package:flutter/material.dart';
import 'package:travel_companion/core/theme/theme.dart';
import 'package:travel_companion/core/widgets/gradient_background.dart';
import 'package:travel_companion/core/widgets/tc_net_image.dart';
import 'package:travel_companion/core/widgets/tc_top_bar.dart';

class ScenicPlayerScreen extends StatefulWidget {
  final String title;
  final String enTitle;
  final String imageUrl;

  const ScenicPlayerScreen({
    super.key,
    required this.title,
    required this.enTitle,
    required this.imageUrl,
  });

  @override
  State<ScenicPlayerScreen> createState() => _ScenicPlayerScreenState();
}

class _ScenicPlayerScreenState extends State<ScenicPlayerScreen> {
  bool _playing = false;
  bool _expanded = false;
  Duration _position = const Duration(seconds: 28);
  static const _total = Duration(minutes: 3, seconds: 45);
  Timer? _ticker;

  void _toggle() {
    setState(() => _playing = !_playing);
    _ticker?.cancel();
    if (_playing) {
      _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted) return;
        if (_position >= _total) {
          _ticker?.cancel();
          setState(() => _playing = false);
          return;
        }
        setState(() => _position += const Duration(seconds: 1));
      });
    }
  }

  void _seek(int seconds) {
    setState(() {
      final next = _position.inSeconds + seconds;
      if (next < 0) {
        _position = Duration.zero;
      } else if (next > _total.inSeconds) {
        _position = _total;
      } else {
        _position = Duration(seconds: next);
      }
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  String _fmt(Duration d) =>
      '${d.inMinutes.toString().padLeft(2, '0')}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final progress =
        _total.inSeconds == 0 ? 0.0 : _position.inSeconds / _total.inSeconds;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const TcTopBar(titleText: '景点讲解'),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  children: [
                    _Header(imageUrl: widget.imageUrl),
                    const SizedBox(height: 20),
                    _TitleBlock(title: widget.title, enTitle: widget.enTitle),
                    const SizedBox(height: 16),
                    _Description(
                      expanded: _expanded,
                      onToggle: () => setState(() => _expanded = !_expanded),
                    ),
                    const SizedBox(height: 32),
                    _ProgressBar(
                      position: _position,
                      total: _total,
                      progress: progress,
                      onChanged: (v) => setState(() {
                        _position = Duration(seconds: (v * _total.inSeconds).toInt());
                      }),
                      fmt: _fmt,
                    ),
                    const SizedBox(height: 24),
                    _Controls(
                      playing: _playing,
                      onPlay: _toggle,
                      onBack15: () => _seek(-15),
                      onForward15: () => _seek(15),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final String imageUrl;
  const _Header({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.xl),
      child: AspectRatio(
        aspectRatio: 16 / 10,
        child: imageUrl.isNotEmpty
            ? TcNetImage(url: imageUrl, fit: BoxFit.cover)
            : Container(color: AppColors.border),
      ),
    );
  }
}

class _TitleBlock extends StatelessWidget {
  final String title;
  final String enTitle;
  const _TitleBlock({required this.title, required this.enTitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        if (enTitle.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            enTitle,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textMuted,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ],
    );
  }
}

class _Description extends StatelessWidget {
  final bool expanded;
  final VoidCallback onToggle;
  const _Description({required this.expanded, required this.onToggle});

  static const _full =
      '浅草寺是东京最古老的寺庙，建于公元628年。寺内供奉着观音菩萨像，是东京香火最为旺盛的寺庙之一。雷门、五重塔、本堂是浅草寺的标志性建筑，吸引着来自世界各地的游客。';

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onToggle,
      behavior: HitTestBehavior.opaque,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _full,
            maxLines: expanded ? 100 : 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 14,
              height: 1.6,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            expanded ? '收起' : '展开',
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  final Duration position;
  final Duration total;
  final double progress;
  final ValueChanged<double> onChanged;
  final String Function(Duration) fmt;

  const _ProgressBar({
    required this.position,
    required this.total,
    required this.progress,
    required this.onChanged,
    required this.fmt,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          fmt(position),
          style: const TextStyle(fontSize: 12, color: AppColors.textTertiary),
        ),
        Expanded(
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 4,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
              activeTrackColor: AppColors.primary,
              inactiveTrackColor: AppColors.divider,
              thumbColor: AppColors.primary,
              overlayColor: AppColors.primary.withOpacity(0.15),
            ),
            child: Slider(
              value: progress.clamp(0.0, 1.0),
              onChanged: onChanged,
            ),
          ),
        ),
        Text(
          fmt(total),
          style: const TextStyle(fontSize: 12, color: AppColors.textTertiary),
        ),
      ],
    );
  }
}

class _Controls extends StatelessWidget {
  final bool playing;
  final VoidCallback onPlay;
  final VoidCallback onBack15;
  final VoidCallback onForward15;

  const _Controls({
    required this.playing,
    required this.onPlay,
    required this.onBack15,
    required this.onForward15,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _CircleIconButton(
          icon: Icons.replay_outlined,
          label: '15',
          onTap: onBack15,
        ),
        const SizedBox(width: 32),
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: AppColors.gradientPrimary),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.35),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: IconButton(
            onPressed: onPlay,
            icon: Icon(
              playing ? Icons.pause : Icons.play_arrow,
              size: 32,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(width: 32),
        _CircleIconButton(
          icon: Icons.forward_5_outlined,
          label: '15',
          forward: true,
          onTap: onForward15,
        ),
      ],
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool forward;
  final VoidCallback onTap;
  const _CircleIconButton({
    required this.icon,
    required this.label,
    this.forward = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 44,
        height: 44,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Transform(
              alignment: Alignment.center,
              transform: forward
                  ? Matrix4.rotationY(3.14159)
                  : Matrix4.identity(),
              child: const Icon(
                Icons.replay,
                size: 36,
                color: AppColors.textSecondary,
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(top: 2),
              child: Text(
                '15',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
