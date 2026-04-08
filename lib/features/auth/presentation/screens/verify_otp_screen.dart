import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../data/repositories/auth_repository.dart';
import '../widgets/primary_button.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen>
    with SingleTickerProviderStateMixin {
  final _pinCtrl = TextEditingController();
  bool _isLoading = false;
  bool _resending = false;
  int _resendTimer = 30;
  late AnimationController _animCtrl;
  late Animation<Offset> _slide;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500));
    _slide = Tween<Offset>(begin: const Offset(0, 0.12), end: Offset.zero)
        .animate(CurvedAnimation(parent: _animCtrl, curve: Curves.easeOutCubic));
    _fade = CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut);
    _animCtrl.forward();
    _startTimer();
  }

  void _startTimer() {
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return false;
      if (_resendTimer <= 0) return false;
      setState(() => _resendTimer--);
      return true;
    });
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    _pinCtrl.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    if (_pinCtrl.text.trim().length < 4) {
      _showSnack('Please enter the complete OTP');
      return;
    }
    setState(() => _isLoading = true);

    final repo = AuthRepository();
    final res = await repo.verifyOtp(otp: _pinCtrl.text.trim());

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (res.success) {
      final token = res.data?['token']?.toString() ?? _pinCtrl.text.trim();
      Navigator.pushNamed(context, '/reset-password', arguments: token);
    } else {
      _showSnack(res.message);
    }
  }

  Future<void> _resend() async {
    if (_resendTimer > 0) return;
    final phone = ModalRoute.of(context)?.settings.arguments as String? ?? '';
    setState(() => _resending = true);

    final repo = AuthRepository();
    final res = await repo.forgotPassword(phone: phone);

    if (!mounted) return;
    setState(() {
      _resending = false;
      _resendTimer = 30;
    });
    _startTimer();
    _showSnack(
      res.success ? 'OTP resent successfully!' : res.message,
      isError: !res.success,
    );
  }

  void _showSnack(String msg, {bool isError = true}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg,
            style: AppTextStyles.bodyMedium.copyWith(color: Colors.white)),
        backgroundColor: isError ? AppColors.error : AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final phone = ModalRoute.of(context)?.settings.arguments as String? ?? '';

    final defaultPinTheme = PinTheme(
      width: 58,
      height: 60,
      textStyle: AppTextStyles.headlineSmall.copyWith(
        color: AppColors.textDark,
        fontWeight: FontWeight.w700,
      ),
      decoration: BoxDecoration(
        color: AppColors.inputFill,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.inputBorder),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        color: AppColors.inputFill,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primary, width: 2),
      ),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        color: AppColors.primary.withAlpha(15),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primary),
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: AppColors.textDark, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: FadeTransition(
        opacity: _fade,
        child: SlideTransition(
          position: _slide,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                Text('FarmerEats', style: AppTextStyles.brandSmall),
                const SizedBox(height: 28),
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: AppColors.brand.withAlpha(20),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Icon(Icons.sms_outlined,
                      color: AppColors.brand, size: 32),
                ),
                const SizedBox(height: 24),
                Text('Verify OTP', style: AppTextStyles.headlineLarge),
                const SizedBox(height: 10),
                RichText(
                  text: TextSpan(
                    style: AppTextStyles.bodyMedium,
                    children: [
                      const TextSpan(text: 'We sent a code to '),
                      TextSpan(
                        text: phone.isNotEmpty ? phone : 'your number',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textDark,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Text('Remember your password? Login',
                      style: AppTextStyles.link),
                ),
                const SizedBox(height: 40),

                // OTP Pin input
                Center(
                  child: Pinput(
                    length: 6,
                    controller: _pinCtrl,
                    defaultPinTheme: defaultPinTheme,
                    focusedPinTheme: focusedPinTheme,
                    submittedPinTheme: submittedPinTheme,
                    onCompleted: (_) => _verify(),
                    separatorBuilder: (_) => const SizedBox(width: 10),
                  ),
                ),

                const SizedBox(height: 36),
                PrimaryButton(
                  label: 'Submit',
                  onPressed: _verify,
                  isLoading: _isLoading,
                ),
                const SizedBox(height: 24),

                // Resend
                Center(
                  child: _resending
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: AppColors.primary),
                        )
                      : GestureDetector(
                          onTap: _resendTimer > 0 ? null : _resend,
                          child: RichText(
                            text: TextSpan(
                              style: AppTextStyles.bodyMedium,
                              children: [
                                const TextSpan(text: 'Resend Code'),
                                if (_resendTimer > 0)
                                  TextSpan(
                                    text: '  (${_resendTimer}s)',
                                    style: AppTextStyles.bodyMedium.copyWith(
                                        color: AppColors.textLight),
                                  )
                                else
                                  TextSpan(
                                    text: ' Now',
                                    style: AppTextStyles.link,
                                  ),
                              ],
                            ),
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
