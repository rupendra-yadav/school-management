import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../models/user_model.dart';
import 'otp_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  final _phoneController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _phoneFocusNode = FocusNode();
  bool _isLoading = false;

  late AnimationController _heroController;
  late Animation<double> _heroFadeAnim;
  late Animation<Offset> _logoSlideAnim;
  late Animation<double> _taglineFadeAnim;

  late AnimationController _sheetController;
  late Animation<Offset> _sheetSlideAnim;
  late Animation<double> _sheetFadeAnim;

  @override
  void initState() {
    super.initState();

    _heroController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _heroFadeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _heroController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );
    _logoSlideAnim =
        Tween<Offset>(begin: const Offset(0, -0.2), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _heroController,
        curve: const Interval(0.0, 0.7, curve: Curves.easeOutCubic),
      ),
    );
    _taglineFadeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _heroController,
        curve: const Interval(0.3, 1.0, curve: Curves.easeOut),
      ),
    );

    _sheetController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    _sheetSlideAnim =
        Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero).animate(
      CurvedAnimation(parent: _sheetController, curve: Curves.easeOutCubic),
    );
    _sheetFadeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _sheetController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _startSequence();
  }

  Future<void> _startSequence() async {
    await _heroController.forward();
    await Future.delayed(const Duration(milliseconds: 160));
    await _sheetController.forward();
    await Future.delayed(const Duration(milliseconds: 100));
    if (mounted) _phoneFocusNode.requestFocus();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _phoneFocusNode.dispose();
    _heroController.dispose();
    _sheetController.dispose();
    super.dispose();
  }

  void _sendOtp() async {
    _phoneFocusNode.unfocus();
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 800));
    if (mounted) {
      setState(() => _isLoading = false);
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => OtpScreen(phone: _phoneController.text.trim()),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return Scaffold(
      // ── THE KEY FIX ──────────────────────────────────────────────────────────
      // Disable scaffold's built-in resize behaviour. If true, Flutter inserts
      // a blank white block between the scaffold body and the keyboard.
      // We instead read viewInsets.bottom ourselves and apply it as padding
      // only to the bottom sheet, so the hero stays full-screen and the sheet
      // simply lifts with the keyboard — zero dead space.
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.primary,
      body: Stack(
        children: [
          // ── Full-screen hero (never resizes) ──────────────────────────────
          Positioned.fill(child: _buildHero()),

          // ── Sheet: anchored to bottom, lifts smoothly with keyboard ───────
          // AnimatedPadding transitions the bottom padding whenever
          // viewInsets.bottom changes (keyboard opens/closes), so the sheet
          // slides up flush against the keyboard — no gap, no blank space.
          AnimatedPadding(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            padding: EdgeInsets.only(bottom: keyboardHeight),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: SlideTransition(
                position: _sheetSlideAnim,
                child: FadeTransition(
                  opacity: _sheetFadeAnim,
                  child: _buildSheet(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── HERO ─────────────────────────────────────────────────────────────────────
  Widget _buildHero() {
    return Stack(
      children: [
        // Deep-blue gradient
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF0D47A1),
                AppColors.primary,
                AppColors.primaryLight,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        // Decorative ring circles
        const Positioned(top: -60, right: -40, child: _Ring(size: 220, opacity: 0.07)),
        const Positioned(top: 100, left: -60, child: _Ring(size: 160, opacity: 0.05)),
        const Positioned(top: 200, right: 50,  child: _Ring(size: 80,  opacity: 0.08)),
        // Dot-grid texture
        Positioned.fill(
          child: Opacity(
            opacity: 0.04,
            child: CustomPaint(painter: _DotGridPainter()),
          ),
        ),
        // Logo + branding
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(left: 32, top: 56),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon box
                SlideTransition(
                  position: _logoSlideAnim,
                  child: FadeTransition(
                    opacity: _heroFadeAnim,
                    child: Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.25),
                          width: 1.5,
                        ),
                      ),
                      child: const Icon(
                        Icons.school_rounded,
                        size: 34,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                // App name
                FadeTransition(
                  opacity: _heroFadeAnim,
                  child: const Text(
                    'EduManage',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -1.0,
                      height: 1.0,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                // Tagline
                FadeTransition(
                  opacity: _taglineFadeAnim,
                  child: Text(
                    'School Management\nSystem',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.72),
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      height: 1.55,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                // Feature pills
                FadeTransition(
                  opacity: _taglineFadeAnim,
                  child: Wrap(
                    spacing: 8,
                    children: ['Fees', 'Attendance', 'Reports']
                        .map((t) => _HeroBadge(label: t))
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ── BOTTOM SHEET ─────────────────────────────────────────────────────────────
  Widget _buildSheet() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x30000000),
            blurRadius: 40,
            offset: Offset(0, -8),
          ),
        ],
      ),
      // mainAxisSize.min means the container is exactly as tall as its
      // children — it will never expand to fill the screen and create dead space
      child: Padding(
        padding: const EdgeInsets.fromLTRB(28, 0, 28, 36),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Drag handle pill
              Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 14, bottom: 26),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.grey300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              // ── Welcome title
              const Text(
                'Welcome Back 👋',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                  letterSpacing: -0.5,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Enter your phone number to receive\na verification code.',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textLight,
                  height: 1.55,
                ),
              ),
              const SizedBox(height: 28),

              // ── Field label
              const Text(
                'Phone Number',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textMedium,
                  letterSpacing: 0.2,
                ),
              ),
              const SizedBox(height: 10),

              // ── Phone input
              TextFormField(
                controller: _phoneController,
                focusNode: _phoneFocusNode,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _sendOtp(),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                  letterSpacing: 0.5,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(11),
                ],
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Please enter your phone number';
                  }
                  if (val.trim().length < 10) {
                    return 'Enter a valid phone number';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: '03XX XXXXXXX',
                  hintStyle: const TextStyle(
                    color: AppColors.grey400,
                    fontWeight: FontWeight.w400,
                    letterSpacing: 0.3,
                  ),
                  filled: true,
                  fillColor: AppColors.grey100,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 0,
                    vertical: 18,
                  ),
                  prefixIcon: Container(
                    padding: const EdgeInsets.only(left: 16, right: 12),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primarySoft,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            '+92',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        const SizedBox(
                          height: 22,
                          child: VerticalDivider(
                            color: AppColors.grey300,
                            width: 1,
                            thickness: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: AppColors.grey300),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: AppColors.grey300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(
                      color: AppColors.primary,
                      width: 2,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(
                      color: AppColors.error,
                      width: 1.5,
                    ),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(
                      color: AppColors.error,
                      width: 2,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 26),

              // ── Send OTP button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _sendOtp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: Colors.white,
                          ),
                        )
                      : const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Send OTP',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.2,
                              ),
                            ),
                            SizedBox(width: 10),
                            Icon(Icons.arrow_forward_rounded, size: 20),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 18),

              // ── Footer note
              Center(
                child: Text(
                  'Your role will be identified after OTP verification',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.grey500,
                    letterSpacing: 0.1,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Helpers ───────────────────────────────────────────────────────────────────

class _Ring extends StatelessWidget {
  final double size;
  final double opacity;
  const _Ring({required this.size, required this.opacity});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white.withOpacity(opacity),
          width: 1.5,
        ),
      ),
    );
  }
}

class _HeroBadge extends StatelessWidget {
  final String label;
  const _HeroBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.18)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: Colors.white.withOpacity(0.9),
          fontSize: 12,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}

class _DotGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const spacing = 28.0;
    const radius = 1.5;
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), radius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
