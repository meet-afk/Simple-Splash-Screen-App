import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import 'screens/register/register_controller.dart';
import 'screens/register/register_step1.dart';
import 'screens/register/register_step2.dart';
import 'screens/register/register_step3.dart';
import 'screens/register/register_step4.dart';
import 'screens/register/register_confirmation.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final RegisterController _controller = RegisterController();
  int _step = 0;

  void _nextStep() => setState(() => _step++);
  void _prevStep() {
    if (_step == 0) {
      Navigator.pop(context);
    } else {
      setState(() => _step--);
    }
  }

  Future<void> _submit() async {
    final res = await _controller.submit();
    if (!mounted) return;
    if (res.success) {
      setState(() => _step = 4);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            res.message,
            style: AppTextStyles.bodyMedium.copyWith(color: Colors.white),
          ),
          backgroundColor: AppColors.error,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          margin: const EdgeInsets.all(16),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_step == 4) {
      return RegisterConfirmation(
        onDone: () => Navigator.pushReplacementNamed(context, '/login'),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _step > 0
          ? AppBar(
              backgroundColor: AppColors.background,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded,
                    color: AppColors.textDark, size: 20),
                onPressed: _prevStep,
              ),
              centerTitle: true,
              title: Text(
                'Step ${_step + 1} of 4',
                style: AppTextStyles.labelMedium
                    .copyWith(color: AppColors.textLight),
              ),
            )
          : null,
      body: SafeArea(
        child: Column(
          children: [
            if (_step > 0) _StepProgress(current: _step, total: 4),
            Expanded(child: _buildStep()),
          ],
        ),
      ),
    );
  }

  Widget _buildStep() {
    switch (_step) {
      case 0:
        return RegisterStep1(
          controller: _controller,
          onNext: _nextStep,
          onBack: _prevStep,
        );
      case 1:
        return RegisterStep2(
          controller: _controller,
          onNext: _nextStep,
          onBack: _prevStep,
        );
      case 2:
        return RegisterStep3(
          controller: _controller,
          onNext: _nextStep,
          onBack: _prevStep,
        );
      case 3:
        return RegisterStep4(
          controller: _controller,
          onSubmit: _submit,
          onBack: _prevStep,
        );
      default:
        return const SizedBox();
    }
  }
}

class _StepProgress extends StatelessWidget {
  final int current;
  final int total;
  const _StepProgress({required this.current, required this.total});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 8),
      child: Row(
        children: List.generate(total, (i) {
          final done = i < current;
          final active = i == current;
          return Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              height: 4,
              decoration: BoxDecoration(
                color: done || active
                    ? AppColors.primary
                    : AppColors.divider,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          );
        }),
      ),
    );
  }
}
