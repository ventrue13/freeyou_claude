import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:travel_companion/core/theme/theme.dart';
import 'package:travel_companion/core/widgets/gradient_background.dart';
import 'package:travel_companion/core/widgets/tc_net_image.dart';
import 'package:travel_companion/core/widgets/tc_top_bar.dart';

/// 景点打卡页面
/// 用户到达景点后进行打卡，支持添加照片和感言
/// 当 viewMode 为 true 时，直接展示已打卡信息（查看模式）
class CheckinScreen extends StatefulWidget {
  final String spotName;
  final String city;
  final String country;
  final String? imageUrl;
  final bool viewMode;
  final String? note;
  final DateTime? checkinTime;

  const CheckinScreen({
    super.key,
    required this.spotName,
    required this.city,
    required this.country,
    this.imageUrl,
    this.viewMode = false,
    this.note,
    this.checkinTime,
  });

  @override
  State<CheckinScreen> createState() => _CheckinScreenState();
}

class _CheckinScreenState extends State<CheckinScreen>
    with SingleTickerProviderStateMixin {
  final _noteController = TextEditingController();
  bool _isCheckingIn = false;
  late bool _checkInComplete;
  late AnimationController _stampController;

  @override
  void initState() {
    super.initState();
    _checkInComplete = widget.viewMode;
    _stampController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    if (widget.viewMode) {
      // 查看模式：延迟一点播放印章动画
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) _stampController.forward();
      });
    }
    if (widget.note != null) {
      _noteController.text = widget.note!;
    }
  }

  @override
  void dispose() {
    _noteController.dispose();
    _stampController.dispose();
    super.dispose();
  }

  void _performCheckIn() async {
    setState(() => _isCheckingIn = true);

    // 模拟打卡过程
    await Future.delayed(const Duration(milliseconds: 500));

    setState(() {
      _isCheckingIn = false;
      _checkInComplete = true;
    });

    _stampController.forward();

    // 显示成功提示
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('🎉 成功打卡 ${widget.spotName}！'),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
      ),
    );
  }

  void _shareToPassport() {
    // TODO: 保存到护照并分享
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              TcTopBar(
                titleText: _checkInComplete
                    ? (widget.viewMode ? '已打卡' : '打卡成功')
                    : '景点打卡',
                onBack: () => context.pop(),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                  children: [
                    // 景点信息卡片
                    _SpotInfoCard(
                      spotName: widget.spotName,
                      city: widget.city,
                      country: widget.country,
                      imageUrl: widget.imageUrl,
                    ),
                    const SizedBox(height: 24),

                    if (!_checkInComplete) ...[
                      // 打卡前：输入感言
                      _NoteInputSection(controller: _noteController),
                      const SizedBox(height: 24),
                      // 打卡按钮
                      _CheckInButton(
                        isLoading: _isCheckingIn,
                        onTap: _performCheckIn,
                      ),
                    ] else ...[
                      // 打卡后：印章动画 + 分享
                      _StampAnimation(
                        controller: _stampController,
                        spotName: widget.spotName,
                        city: widget.city,
                        country: widget.country,
                        note: _noteController.text.isNotEmpty
                            ? _noteController.text
                            : null,
                      ),
                      const SizedBox(height: 32),
                      // 分享按钮
                      _ShareButtons(onShare: _shareToPassport),
                      const SizedBox(height: 16),
                      // 继续探索
                      _ContinueButton(onTap: () => context.pop()),
                    ],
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

// ==================== 景点信息卡片 ====================

class _SpotInfoCard extends StatelessWidget {
  final String spotName;
  final String city;
  final String country;
  final String? imageUrl;

  const _SpotInfoCard({
    required this.spotName,
    required this.city,
    required this.country,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 图片
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppRadius.xl),
            ),
            child: imageUrl != null
                ? TcNetImage(
                    url: imageUrl!,
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.cover,
                  )
                : Container(
                    width: double.infinity,
                    height: 180,
                    color: AppColors.primaryBg,
                    child: const Icon(
                      Icons.photo_camera_outlined,
                      size: 48,
                      color: AppColors.primary,
                    ),
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  spotName,
                  style: AppTypography.h1,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 14,
                      color: AppColors.textMuted,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '$city · $country',
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                // 打卡状态
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primaryBg,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.near_me,
                        size: 14,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '距离景点 50m',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== 感言输入 ====================

class _NoteInputSection extends StatelessWidget {
  final TextEditingController controller;

  const _NoteInputSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '打卡感言',
          style: AppTypography.h3,
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: AppColors.border),
          ),
          child: TextField(
            controller: controller,
            maxLines: 4,
            maxLength: 100,
            style: AppTypography.body,
            decoration: InputDecoration(
              hintText: '写下此刻的心情...（可选）',
              hintStyle: AppTypography.body.copyWith(
                color: AppColors.textPlaceholder,
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(12),
              counterStyle: AppTypography.caption.copyWith(
                color: AppColors.textMuted,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ==================== 打卡按钮 ====================

class _CheckInButton extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onTap;

  const _CheckInButton({required this.isLoading, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 60,
        decoration: BoxDecoration(
          gradient: isLoading
              ? LinearGradient(
                  colors: [
                    AppColors.textPlaceholder.withOpacity(0.3),
                    AppColors.textPlaceholder.withOpacity(0.2),
                  ],
                )
              : const LinearGradient(
                  colors: AppColors.gradientPrimary,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
          borderRadius: BorderRadius.circular(AppRadius.lg),
          boxShadow: isLoading ? null : AppShadows.button,
        ),
        child: Center(
          child: isLoading
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.fingerprint,
                      color: Colors.white,
                      size: 24,
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      '确认打卡',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

// ==================== 印章动画 ====================

class _StampAnimation extends StatelessWidget {
  final AnimationController controller;
  final String spotName;
  final String city;
  final String country;
  final String? note;

  const _StampAnimation({
    required this.controller,
    required this.spotName,
    required this.city,
    required this.country,
    this.note,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final scale = Tween<double>(begin: 2.0, end: 1.0)
            .animate(CurvedAnimation(
              parent: controller,
              curve: Curves.elasticOut,
            ))
            .value;
        final opacity = Tween<double>(begin: 0.0, end: 1.0)
            .animate(CurvedAnimation(
              parent: controller,
              curve: const Interval(0.0, 0.5),
            ))
            .value;

        return Opacity(
          opacity: opacity,
          child: Transform.scale(
            scale: scale,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF1E3A5F),
                    Color(0xFF2D5A87),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(AppRadius.xl),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF2D5A87).withOpacity(0.4),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // 印章图标
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3),
                        width: 2,
                      ),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '打卡成功',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Colors.white.withOpacity(0.95),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    spotName,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white.withOpacity(0.85),
                    ),
                  ),
                  Text(
                    '$city · $country',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white.withOpacity(0.6),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                    child: Text(
                      '${DateTime.now().month}月${DateTime.now().day}日 ${DateTime.now().hour.toString().padLeft(2, '0')}:${DateTime.now().minute.toString().padLeft(2, '0')}',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),
                  ),
                  if (note != null) ...[
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      child: Text(
                        '"$note"',
                        style: TextStyle(
                          fontSize: 14,
                          fontStyle: FontStyle.italic,
                          color: Colors.white.withOpacity(0.85),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// ==================== 分享按钮 ====================

class _ShareButtons extends StatelessWidget {
  final VoidCallback onShare;

  const _ShareButtons({required this.onShare});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '分享你的打卡',
          style: AppTypography.h3,
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _ShareButton(
                icon: Icons.collections_bookmark_outlined,
                label: '保存到护照',
                color: AppColors.primary,
                onTap: onShare,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _ShareButton(
                icon: Icons.share_outlined,
                label: '分享海报',
                color: AppColors.accent,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('分享海报已生成，可保存到相册'),
                      backgroundColor: AppColors.primary,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadius.lg),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ShareButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ShareButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(
            color: color.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, size: 24, color: color),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== 继续探索按钮 ====================

class _ContinueButton extends StatelessWidget {
  final VoidCallback onTap;

  const _ContinueButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '继续探索',
              style: AppTypography.body.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.arrow_forward,
              size: 16,
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
