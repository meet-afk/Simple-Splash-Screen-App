import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_text_styles.dart';
import '../../widgets/primary_button.dart';
import 'register_controller.dart';

class RegisterStep3 extends StatefulWidget {
  final RegisterController controller;
  final VoidCallback onNext;
  final VoidCallback onBack;

  const RegisterStep3({
    super.key,
    required this.controller,
    required this.onNext,
    required this.onBack,
  });

  @override
  State<RegisterStep3> createState() => _RegisterStep3State();
}

class _RegisterStep3State extends State<RegisterStep3>
    with SingleTickerProviderStateMixin {
  String? _filePath;
  String? _fileName;
  bool _picking = false;
  late AnimationController _animCtrl;
  late Animation<Offset> _slide;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _filePath = widget.controller.proofFilePath;
    _fileName = widget.controller.proofFileName;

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

  Future<void> _pickFile() async {
    setState(() => _picking = true);
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
      );
      if (result != null && result.files.single.path != null) {
        setState(() {
          _filePath = result.files.single.path;
          _fileName = result.files.single.name;
        });
      }
    } catch (_) {}
    setState(() => _picking = false);
  }

  void _next() {
    if (_filePath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please attach your registration proof',
              style: AppTextStyles.bodyMedium.copyWith(color: Colors.white)),
          backgroundColor: AppColors.error,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          margin: const EdgeInsets.all(16),
        ),
      );
      return;
    }
    widget.controller.proofFilePath = _filePath;
    widget.controller.proofFileName = _fileName;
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('FarmerEats', style: AppTextStyles.brandSmall),
              const SizedBox(height: 20),
              Text('Verification', style: AppTextStyles.headlineLarge),
              const SizedBox(height: 8),
              Text(
                'Attach a valid proof of your business registration. Accepted formats: PDF, JPG, PNG.',
                style: AppTextStyles.bodyMedium,
              ),
              const SizedBox(height: 36),
              // Upload area
              GestureDetector(
                onTap: _pickFile,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: double.infinity,
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: _filePath != null
                        ? AppColors.primary.withAlpha(15)
                        : AppColors.inputFill,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _filePath != null
                          ? AppColors.primary
                          : AppColors.inputBorder,
                      width: 1.5,
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        child: _filePath != null
                            ? Container(
                                key: const ValueKey('done'),
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withAlpha(20),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.check_circle_outline_rounded,
                                  color: AppColors.primary,
                                  size: 38,
                                ),
                              )
                            : Container(
                                key: const ValueKey('upload'),
                                width: 64,
                                height: 64,
                                decoration: const BoxDecoration(
                                  color: AppColors.inputBorder,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.upload_file_outlined,
                                  color: AppColors.textLight,
                                  size: 32,
                                ),
                              ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _filePath != null
                            ? _fileName ?? 'File attached'
                            : 'Tap to attach proof of registration',
                        style: _filePath != null
                            ? AppTextStyles.titleMedium.copyWith(
                                color: AppColors.primary,
                              )
                            : AppTextStyles.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _filePath != null
                            ? 'Tap to change file'
                            : 'PDF, JPG or PNG  •  Max 10MB',
                        style: AppTextStyles.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
              if (_picking) ...[
                const SizedBox(height: 16),
                const Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                ),
              ],
              const SizedBox(height: 40),
              PrimaryButton(label: 'Continue', onPressed: _next),
            ],
          ),
        ),
      ),
    );
  }
}
