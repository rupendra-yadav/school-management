import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';
import '../controller/student_controller.dart';
import '../model/student_model.dart';

class AddEditStudentScreen extends StatefulWidget {
  final StudentModel? student; // null = add mode, non-null = edit mode

  const AddEditStudentScreen({super.key, this.student});

  @override
  State<AddEditStudentScreen> createState() => _AddEditStudentScreenState();
}

class _AddEditStudentScreenState extends State<AddEditStudentScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _classCtrl;
  late final TextEditingController _rollCtrl;
  late final TextEditingController _guardianCtrl;
  late final TextEditingController _phoneCtrl;

  bool _isSaving = false;
  bool get _isEditMode => widget.student != null;

  @override
  void initState() {
    super.initState();
    final s = widget.student;
    _nameCtrl = TextEditingController(text: s?.name ?? '');
    _classCtrl = TextEditingController(text: s?.className ?? '');
    _rollCtrl = TextEditingController(text: s?.rollNumber ?? '');
    _guardianCtrl = TextEditingController(text: s?.guardianName ?? '');
    _phoneCtrl = TextEditingController(text: s?.phone ?? '');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _classCtrl.dispose();
    _rollCtrl.dispose();
    _guardianCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);
    final ctrl = context.read<StudentController>();
    bool success;

    if (_isEditMode) {
      success = await ctrl.updateStudent(
        widget.student!.copyWith(
          name: _nameCtrl.text,
          className: _classCtrl.text,
          rollNumber: _rollCtrl.text,
          guardianName: _guardianCtrl.text,
          phone: _phoneCtrl.text,
        ),
      );
    } else {
      success = await ctrl.addStudent(
        name: _nameCtrl.text,
        className: _classCtrl.text,
        rollNumber: _rollCtrl.text,
        guardianName: _guardianCtrl.text,
        phone: _phoneCtrl.text,
      );
    }

    if (!mounted) return;
    setState(() => _isSaving = false);

    if (success) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_isEditMode
              ? 'Student updated successfully'
              : 'Student added successfully'),
          backgroundColor: AppColors.success,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Something went wrong. Please try again.'),
          backgroundColor: AppColors.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey50,
      appBar: AppBar(
        title: Text(_isEditMode ? 'Edit Student' : 'Add Student'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Basic Info ────────────────────────────────────────────────
              _FormSection(
                title: 'Basic Information',
                children: [
                  CustomTextField(
                    label: 'Full Name',
                    hint: 'e.g. Ahmed Khan',
                    controller: _nameCtrl,
                    prefixIcon: const Icon(Icons.person_outline_rounded,
                        color: AppColors.grey500, size: 20),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'Name is required';
                      }
                      if (v.trim().length < 2) {
                        return 'Name must be at least 2 characters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          label: 'Class',
                          hint: 'e.g. 10-A',
                          controller: _classCtrl,
                          prefixIcon: const Icon(Icons.class_outlined,
                              color: AppColors.grey500, size: 20),
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'Required'
                              : null,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: CustomTextField(
                          label: 'Roll Number',
                          hint: 'e.g. 23',
                          controller: _rollCtrl,
                          keyboardType: TextInputType.text,
                          prefixIcon: const Icon(Icons.tag_rounded,
                              color: AppColors.grey500, size: 20),
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'Required'
                              : null,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // ── Guardian Info ─────────────────────────────────────────────
              _FormSection(
                title: 'Guardian Information',
                subtitle: 'Optional',
                children: [
                  CustomTextField(
                    label: 'Guardian Name',
                    hint: 'e.g. Mr. Ali Khan',
                    controller: _guardianCtrl,
                    prefixIcon: const Icon(Icons.people_outline_rounded,
                        color: AppColors.grey500, size: 20),
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    label: 'Contact Number',
                    hint: '03XX XXXXXXX',
                    controller: _phoneCtrl,
                    keyboardType: TextInputType.phone,
                    prefixIcon: const Icon(Icons.phone_outlined,
                        color: AppColors.grey500, size: 20),
                  ),
                ],
              ),
              const SizedBox(height: 28),

              // ── Save button ───────────────────────────────────────────────
              CustomButton(
                label: _isEditMode ? 'Save Changes' : 'Add Student',
                onPressed: _save,
                isLoading: _isSaving,
                icon: _isEditMode
                    ? Icons.save_rounded
                    : Icons.person_add_rounded,
              ),
              const SizedBox(height: 12),
              if (_isEditMode)
                CustomButton(
                  label: 'Cancel',
                  onPressed: () => Navigator.pop(context),
                  isOutlined: true,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Section container ──────────────────────────────────────────────────────────
class _FormSection extends StatelessWidget {
  final String title;
  final String? subtitle;
  final List<Widget> children;

  const _FormSection({
    required this.title,
    this.subtitle,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.grey200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                  letterSpacing: -0.2,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.grey100,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    subtitle!,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textLight,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 18),
          ...children,
        ],
      ),
    );
  }
}
