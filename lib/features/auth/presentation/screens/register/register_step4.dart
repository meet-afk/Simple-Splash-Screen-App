import 'package:flutter/material.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_text_styles.dart';
import '../../widgets/primary_button.dart';
import 'register_controller.dart';

class RegisterStep4 extends StatefulWidget {
  final RegisterController controller;
  final Future<void> Function() onSubmit;
  final VoidCallback onBack;

  const RegisterStep4({
    super.key,
    required this.controller,
    required this.onSubmit,
    required this.onBack,
  });

  @override
  State<RegisterStep4> createState() => _RegisterStep4State();
}

class _RegisterStep4State extends State<RegisterStep4>
    with SingleTickerProviderStateMixin {
  static const List<String> _days = [
    'mon', 'tue', 'wed', 'thu', 'fri', 'sat', 'sun'
  ];
  static const List<String> _dayLabels = [
    'M', 'T', 'W', 'T', 'F', 'S', 'S'
  ];
  static const List<String> _timeSlots = [
    '8:00am - 10:00am',
    '10:00am - 1:00pm',
    '1:00pm - 4:00pm',
    '4:00pm - 7:00pm',
  ];

  late Map<String, List<String>> _hours;
  int _selectedDayIndex = 0;
  bool _isLoading = false;
  late AnimationController _animCtrl;
  late Animation<Offset> _slide;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    // Deep copy from controller
    _hours = {
      for (final entry in widget.controller.businessHours.entries)
        entry.key: List<String>.from(entry.value)
    };

    _animCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500));
    _slide = Tween<Offset>(
            begin: const Offset(0.05, 0), end: Offset.zero)
        .animate(
            CurvedAnimation(parent: _animCtrl, curve: Curves.easeOutCubic));
    _fade = CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut);
    _animCtrl.forward();
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    super.dispose();
  }

  void _toggleSlot(String slot) {
    final day = _days[_selectedDayIndex];
    setState(() {
      if (_hours[day]!.contains(slot)) {
        _hours[day]!.remove(slot);
      } else {
        _hours[day]!.add(slot);
      }
    });
  }

  bool _hasAnyHours() {
    return _hours.values.any((slots) => slots.isNotEmpty);
  }

  Future<void> _submit() async {
    if (!_hasAnyHours()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please select at least one business hour slot.',
              style: AppTextStyles.bodyMedium.copyWith(color: Colors.white)),
          backgroundColor: AppColors.warning,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          margin: const EdgeInsets.all(16),
        ),
      );
      return;
    }

    // Save hours back to controller
    widget.controller.businessHours = _hours;
    setState(() => _isLoading = true);
    await widget.onSubmit();
    if (mounted) setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final selectedDay = _days[_selectedDayIndex];
    final selectedSlots = _hours[selectedDay]!;

    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(28, 8, 28, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('FarmerEats', style: AppTextStyles.brandSmall),
              const SizedBox(height: 20),
              Text('Business Hours', style: AppTextStyles.headlineLarge),
              const SizedBox(height: 6),
              Text(
                'Choose the hours you\'d like to be open for deliveries.',
                style: AppTextStyles.bodyMedium,
              ),
              const SizedBox(height: 28),

              // Day selector tabs
              Container(
                decoration: BoxDecoration(
                  color: AppColors.inputFill,
                  borderRadius: BorderRadius.circular(14),
                ),
                padding: const EdgeInsets.all(4),
                child: Row(
                  children: List.generate(_days.length, (i) {
                    final isSelected = i == _selectedDayIndex;
                    final hasSlots = _hours[_days[i]]!.isNotEmpty;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedDayIndex = i),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          height: 40,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primary
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Text(
                                _dayLabels[i],
                                style: AppTextStyles.titleMedium.copyWith(
                                  color: isSelected
                                      ? Colors.white
                                      : AppColors.textMedium,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              if (hasSlots && !isSelected)
                                Positioned(
                                  top: 5,
                                  right: 6,
                                  child: Container(
                                    width: 6,
                                    height: 6,
                                    decoration: const BoxDecoration(
                                      color: AppColors.primary,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),

              const SizedBox(height: 24),
              Text(
                'Available time slots',
                style: AppTextStyles.titleMedium.copyWith(
                    color: AppColors.textDark),
              ),
              const SizedBox(height: 14),

              // Time slot chips
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: _timeSlots.map((slot) {
                  final isSelected = selectedSlots.contains(slot);
                  return GestureDetector(
                    onTap: () => _toggleSlot(slot),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.chipUnselected,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.inputBorder,
                        ),
                      ),
                      child: Text(
                        slot,
                        style: AppTextStyles.labelMedium.copyWith(
                          color: isSelected
                              ? Colors.white
                              : AppColors.chipUnselectedText,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 28),

              // Summary card
              if (_hasAnyHours()) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withAlpha(15),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                        color: AppColors.primary.withAlpha(60)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Your Schedule',
                        style: AppTextStyles.titleMedium
                            .copyWith(color: AppColors.primary),
                      ),
                      const SizedBox(height: 10),
                      ..._days.map((d) {
                        final slots = _hours[d]!;
                        if (slots.isEmpty) return const SizedBox.shrink();
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 36,
                                child: Text(
                                  d[0].toUpperCase() + d.substring(1),
                                  style: AppTextStyles.labelMedium.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textDark,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  slots.join(', '),
                                  style: AppTextStyles.bodySmall.copyWith(
                                      color: AppColors.textMedium),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],

              PrimaryButton(
                label: 'Sign Up',
                onPressed: _submit,
                isLoading: _isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
