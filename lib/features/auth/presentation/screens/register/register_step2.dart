import 'package:flutter/material.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_text_styles.dart';
import '../../../../../core/utils/validators.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/primary_button.dart';
import 'register_controller.dart';

class RegisterStep2 extends StatefulWidget {
  final RegisterController controller;
  final VoidCallback onNext;
  final VoidCallback onBack;

  const RegisterStep2({
    super.key,
    required this.controller,
    required this.onNext,
    required this.onBack,
  });

  @override
  State<RegisterStep2> createState() => _RegisterStep2State();
}

class _RegisterStep2State extends State<RegisterStep2>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _bizNameCtrl;
  late final TextEditingController _infNameCtrl;
  late final TextEditingController _addressCtrl;
  late final TextEditingController _cityCtrl;
  late final TextEditingController _stateCtrl;
  late final TextEditingController _zipCtrl;
  late AnimationController _animCtrl;
  late Animation<Offset> _slide;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    final c = widget.controller;
    _bizNameCtrl = TextEditingController(text: c.businessName);
    _infNameCtrl = TextEditingController(text: c.informalName);
    _addressCtrl = TextEditingController(text: c.address);
    _cityCtrl = TextEditingController(text: c.city);
    _stateCtrl = TextEditingController(text: c.state);
    _zipCtrl = TextEditingController(text: c.zipCode);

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
    _bizNameCtrl.dispose();
    _infNameCtrl.dispose();
    _addressCtrl.dispose();
    _cityCtrl.dispose();
    _stateCtrl.dispose();
    _zipCtrl.dispose();
    super.dispose();
  }

  void _next() {
    if (!_formKey.currentState!.validate()) return;
    final c = widget.controller;
    c.businessName = _bizNameCtrl.text.trim();
    c.informalName = _infNameCtrl.text.trim();
    c.address = _addressCtrl.text.trim();
    c.city = _cityCtrl.text.trim();
    c.state = _stateCtrl.text.trim();
    c.zipCode = _zipCtrl.text.trim();
    widget.onNext();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(28, 8, 28, 32),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('FarmerEats', style: AppTextStyles.brandSmall),
                const SizedBox(height: 20),
                Text('Farm Info', style: AppTextStyles.headlineLarge),
                const SizedBox(height: 6),
                Text('Step 2 of 4 — Tell us about your farm',
                    style: AppTextStyles.bodyMedium),
                const SizedBox(height: 28),
                _sectionLabel('Business Details'),
                const SizedBox(height: 12),
                CustomTextField(
                  hint: 'Business Name',
                  controller: _bizNameCtrl,
                  prefixIcon: Icons.store_outlined,
                  validator: (v) => Validators.required(v, 'Business name'),
                ),
                const SizedBox(height: 14),
                CustomTextField(
                  hint: 'Informal / Trade Name',
                  controller: _infNameCtrl,
                  prefixIcon: Icons.badge_outlined,
                  validator: (v) => Validators.required(v, 'Informal name'),
                ),
                const SizedBox(height: 22),
                _sectionLabel('Location'),
                const SizedBox(height: 12),
                CustomTextField(
                  hint: 'Street Address',
                  controller: _addressCtrl,
                  prefixIcon: Icons.location_on_outlined,
                  validator: (v) => Validators.required(v, 'Address'),
                ),
                const SizedBox(height: 14),
                CustomTextField(
                  hint: 'City',
                  controller: _cityCtrl,
                  prefixIcon: Icons.location_city_outlined,
                  validator: (v) => Validators.required(v, 'City'),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: CustomTextField(
                        hint: 'State',
                        controller: _stateCtrl,
                        validator: (v) => Validators.required(v, 'State'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: CustomTextField(
                        hint: 'ZIP Code',
                        controller: _zipCtrl,
                        keyboardType: TextInputType.number,
                        validator: Validators.zipCode,
                        textInputAction: TextInputAction.done,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                PrimaryButton(label: 'Continue', onPressed: _next),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Text(
      text,
      style: AppTextStyles.titleMedium.copyWith(
        color: AppColors.textDark,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
