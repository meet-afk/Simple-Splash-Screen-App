import 'package:flutter/material.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_text_styles.dart';
import '../../../../../core/utils/validators.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/social_button.dart';
import 'register_controller.dart';

class RegisterStep1 extends StatefulWidget {
  final RegisterController controller;
  final VoidCallback onNext;
  final VoidCallback onBack;

  const RegisterStep1({
    super.key,
    required this.controller,
    required this.onNext,
    required this.onBack,
  });

  @override
  State<RegisterStep1> createState() => _RegisterStep1State();
}

class _RegisterStep1State extends State<RegisterStep1>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _passCtrl;
  late final TextEditingController _confirmCtrl;
  late AnimationController _animCtrl;
  late Animation<Offset> _slide;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    final c = widget.controller;
    _nameCtrl = TextEditingController(text: c.fullName);
    _emailCtrl = TextEditingController(text: c.email);
    _phoneCtrl = TextEditingController(text: c.phone);
    _passCtrl = TextEditingController(text: c.password);
    _confirmCtrl = TextEditingController(text: c.password);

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
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  void _next() {
    if (!_formKey.currentState!.validate()) return;
    final c = widget.controller;
    c.fullName = _nameCtrl.text.trim();
    c.email = _emailCtrl.text.trim();
    c.phone = _phoneCtrl.text.trim();
    c.password = _passCtrl.text;
    widget.onNext();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                Text('FarmerEats', style: AppTextStyles.brandSmall),
                const SizedBox(height: 20),
                Text('Welcome!', style: AppTextStyles.displayMedium),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text('Already have an account? ', style: AppTextStyles.bodyMedium),
                    GestureDetector(
                      onTap: widget.onBack,
                      child: Text('Login', style: AppTextStyles.link),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                // Social (optional quick sign up)
                SocialLoginRow(
                  onGoogle: () {},
                  onApple: () {},
                  onFacebook: () {},
                ),
                const SizedBox(height: 24),
                const Divider(color: AppColors.divider),
                const SizedBox(height: 16),
                CustomTextField(
                  hint: 'Full Name',
                  controller: _nameCtrl,
                  prefixIcon: Icons.person_outline,
                  validator: (v) => Validators.required(v, 'Full name'),
                ),
                const SizedBox(height: 14),
                CustomTextField(
                  hint: 'Email Address',
                  controller: _emailCtrl,
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  validator: Validators.email,
                ),
                const SizedBox(height: 14),
                CustomTextField(
                  hint: 'Phone Number',
                  controller: _phoneCtrl,
                  prefixIcon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                  validator: Validators.phone,
                ),
                const SizedBox(height: 14),
                CustomTextField(
                  hint: 'Password',
                  controller: _passCtrl,
                  prefixIcon: Icons.lock_outline,
                  isPassword: true,
                  validator: Validators.password,
                ),
                const SizedBox(height: 14),
                CustomTextField(
                  hint: 'Confirm Password',
                  controller: _confirmCtrl,
                  prefixIcon: Icons.lock_outline,
                  isPassword: true,
                  textInputAction: TextInputAction.done,
                  validator: (v) =>
                      Validators.confirmPassword(v, _passCtrl.text),
                ),
                const SizedBox(height: 32),
                PrimaryButton(label: 'Continue', onPressed: _next),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
