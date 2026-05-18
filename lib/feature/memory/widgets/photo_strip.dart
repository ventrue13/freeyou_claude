import 'package:flutter/material.dart';
import '../../../core/model/memory.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/tc_net_image.dart';

/// 旅行相册4张缩略图，最后一张叠加 +N
class PhotoStrip extends StatelessWidget {
  final Memory memory;
  const PhotoStrip({super.key, required this.memory});

  @override
  Widget build(BuildContext context) {
    final thumbs = memory.photoThumbnails;
    final visible = thumbs.take(3).toList();
    final extra = memory.photoCount - 3;
    return Row(
      children: [
        for (int i = 0; i < visible.length; i++) ...[
          Expanded(child: _Thumb(url: visible[i])),
          if (i < visible.length - 1 || thumbs.length > 3)
            const SizedBox(width: 8),
        ],
        if (thumbs.length > 3)
          Expanded(
            child: _MoreThumb(
              url: thumbs[3],
              extra: extra,
            ),
          ),
      ],
    );
  }
}

class _Thumb extends StatelessWidget {
  final String url;
  const _Thumb({required this.url});
  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: TcNetImage(url: url, fit: BoxFit.cover),
      ),
    );
  }
}

class _MoreThumb extends StatelessWidget {
  final String url;
  final int extra;
  const _MoreThumb({required this.url, required this.extra});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Stack(
          fit: StackFit.expand,
          children: [
            TcNetImage(url: url, fit: BoxFit.cover),
            Container(color: Colors.black.withOpacity(0.4)),
            Center(
              child: Text(
                '+$extra',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
