import 'package:flutter/material.dart';
import 'package:travel_companion/core/theme/theme.dart';
import 'package:travel_companion/core/widgets/gradient_background.dart';
import 'package:travel_companion/core/widgets/tc_top_bar.dart';

/// AI 行程规划页面
/// 用户输入时间/地点/预算/偏好，AI生成行程
class PlanAiPlannerScreen extends StatefulWidget {
  const PlanAiPlannerScreen({super.key});

  @override
  State<PlanAiPlannerScreen> createState() => _PlanAiPlannerScreenState();
}

class _PlanAiPlannerScreenState extends State<PlanAiPlannerScreen> {
  final _destinationController = TextEditingController();
  final _budgetController = TextEditingController();
  DateTime? _startDate;
  DateTime? _endDate;
  final Set<String> _selectedPreferences = {};

  final List<Map<String, dynamic>> _preferences = [
    {'icon': Icons.camera_alt_outlined, 'label': '拍照打卡'},
    {'icon': Icons.restaurant_outlined, 'label': '美食探索'},
    {'icon': Icons.museum_outlined, 'label': '文化历史'},
    {'icon': Icons.shopping_bag_outlined, 'label': '购物血拼'},
    {'icon': Icons.nature_outlined, 'label': '自然风光'},
    {'icon': Icons.nightlife_outlined, 'label': '夜生活'},
    {'icon': Icons.family_restroom_outlined, 'label': '亲子游'},
    {'icon': Icons.fitness_center_outlined, 'label': '户外探险'},
    {'icon': Icons.spa_outlined, 'label': '休闲度假'},
    {'icon': Icons.local_cafe_outlined, 'label': '咖啡探店'},
  ];

  bool get _canGenerate {
    return _destinationController.text.isNotEmpty &&
        _startDate != null &&
        _endDate != null;
  }

  @override
  void dispose() {
    _destinationController.dispose();
    _budgetController.dispose();
    super.dispose();
  }

  Future<void> _pickDate(bool isStart) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: isStart ? now : (_startDate ?? now).add(const Duration(days: 1)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              surface: AppColors.surface,
              onSurface: AppColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          _startDate = picked;
          if (_endDate != null && _endDate!.isBefore(picked)) {
            _endDate = null;
          }
        } else {
          _endDate = picked;
        }
      });
    }
  }

  String _formatDate(DateTime date) {
    return '${date.month}月${date.day}日';
  }

  void _generatePlan() {
    // TODO: 调用AI生成行程
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _GeneratingDialog(
        destination: _destinationController.text,
        onComplete: () {
          Navigator.pop(context);
          // TODO: 导航到生成的行程结果页
        },
      ),
    );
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
              const TcTopBar(titleText: 'AI 行程规划'),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                  children: [
                    // 目的地
                    _SectionTitle(
                      icon: Icons.location_on_outlined,
                      title: '目的地',
                    ),
                    const SizedBox(height: 10),
                    _InputField(
                      controller: _destinationController,
                      hint: '输入城市或国家，如：日本·东京',
                      prefixIcon: Icons.location_on_outlined,
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 24),
                    // 日期
                    _SectionTitle(
                      icon: Icons.calendar_today_outlined,
                      title: '出行日期',
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _DatePickerButton(
                            label: '出发日期',
                            date: _startDate,
                            onTap: () => _pickDate(true),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _DatePickerButton(
                            label: '返程日期',
                            date: _endDate,
                            onTap: () => _pickDate(false),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    // 预算
                    _SectionTitle(
                      icon: Icons.account_balance_wallet_outlined,
                      title: '预算范围（可选）',
                    ),
                    const SizedBox(height: 10),
                    _InputField(
                      controller: _budgetController,
                      hint: '如：10000',
                      prefixIcon: Icons.currency_yen,
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 24),
                    // 偏好
                    _SectionTitle(
                      icon: Icons.favorite_border,
                      title: '旅行偏好（多选）',
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: _preferences.map((pref) {
                        final label = pref['label'] as String;
                        final isSelected = _selectedPreferences.contains(label);
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              if (isSelected) {
                                _selectedPreferences.remove(label);
                              } else {
                                _selectedPreferences.add(label);
                              }
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.surface,
                              borderRadius: BorderRadius.circular(AppRadius.pill),
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.border,
                                width: 1.5,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  pref['icon'] as IconData,
                                  size: 16,
                                  color: isSelected
                                      ? Colors.white
                                      : AppColors.textSecondary,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  label,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: isSelected
                                        ? Colors.white
                                        : AppColors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 32),
                    // 生成按钮
                    GestureDetector(
                      onTap: _canGenerate ? _generatePlan : null,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        height: 56,
                        decoration: BoxDecoration(
                          gradient: _canGenerate
                              ? const LinearGradient(
                                  colors: AppColors.gradientPrimary,
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                )
                              : LinearGradient(
                                  colors: [
                                    AppColors.textPlaceholder.withOpacity(0.3),
                                    AppColors.textPlaceholder.withOpacity(0.2),
                                  ],
                                ),
                          borderRadius: BorderRadius.circular(AppRadius.lg),
                          boxShadow: _canGenerate ? AppShadows.button : null,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.auto_awesome,
                              size: 20,
                              color: _canGenerate
                                  ? Colors.white
                                  : AppColors.textPlaceholder,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              '生成行程',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: _canGenerate
                                    ? Colors.white
                                    : AppColors.textPlaceholder,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Center(
                      child: Text(
                        'AI 将根据您的输入，结合季节和热门景点智能规划',
                        style: AppTypography.caption.copyWith(
                          color: AppColors.textMuted,
                        ),
                      ),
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

class _SectionTitle extends StatelessWidget {
  final IconData icon;
  final String title;

  const _SectionTitle({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.primary),
        const SizedBox(width: 8),
        Text(
          title,
          style: AppTypography.body.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

class _InputField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData prefixIcon;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;

  const _InputField({
    required this.controller,
    required this.hint,
    required this.prefixIcon,
    this.keyboardType,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        onChanged: onChanged,
        style: AppTypography.body,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: AppTypography.body.copyWith(
            color: AppColors.textPlaceholder,
          ),
          prefixIcon: Icon(prefixIcon, size: 20, color: AppColors.textMuted),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
      ),
    );
  }
}

class _DatePickerButton extends StatelessWidget {
  final String label;
  final DateTime? date;
  final VoidCallback onTap;

  const _DatePickerButton({
    required this.label,
    required this.date,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: date != null
              ? AppColors.primary.withOpacity(0.05)
              : AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(
            color: date != null
                ? AppColors.primary.withOpacity(0.3)
                : AppColors.border,
            width: 1.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTypography.caption.copyWith(
                color: AppColors.textMuted,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              date != null
                  ? '${date!.year}年${date!.month}月${date!.day}日'
                  : '选择日期',
              style: AppTypography.body.copyWith(
                fontWeight: FontWeight.w600,
                color: date != null
                    ? AppColors.textPrimary
                    : AppColors.textPlaceholder,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 生成中弹窗
class _GeneratingDialog extends StatefulWidget {
  final String destination;
  final VoidCallback onComplete;

  const _GeneratingDialog({
    required this.destination,
    required this.onComplete,
  });

  @override
  State<_GeneratingDialog> createState() => _GeneratingDialogState();
}

class _GeneratingDialogState extends State<_GeneratingDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  int _step = 0;
  final List<String> _steps = [
    '正在分析目的地信息...',
    '检索当季热门景点...',
    '根据偏好筛选推荐...',
    '规划最优路线...',
    '生成每日行程...',
    '完成！',
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
    _controller.forward();
    _simulateGeneration();
  }

  void _simulateGeneration() async {
    for (var i = 0; i < _steps.length; i++) {
      await Future.delayed(const Duration(milliseconds: 600));
      if (mounted) {
        setState(() => _step = i);
      }
    }
    await Future.delayed(const Duration(milliseconds: 500));
    if (mounted) {
      widget.onComplete();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.xl),
          boxShadow: AppShadows.elevated,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 动画图标
            SizedBox(
              width: 60,
              height: 60,
              child: CircularProgressIndicator(
                value: (_step + 1) / _steps.length,
                strokeWidth: 4,
                backgroundColor: AppColors.primaryBg,
                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              '正在规划 ${widget.destination} 行程',
              style: AppTypography.h3,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Text(
                _steps[_step],
                key: ValueKey(_step),
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            // 步骤指示器
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_steps.length, (index) {
                return Container(
                  width: 6,
                  height: 6,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: index <= _step
                        ? AppColors.primary
                        : AppColors.textPlaceholder.withOpacity(0.3),
                    shape: BoxShape.circle,
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
