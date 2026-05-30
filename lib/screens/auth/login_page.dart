import 'package:flutter/material.dart';
import 'package:teacher_app/core/theme/app_colors.dart';
import 'package:teacher_app/core/theme/app_text_style.dart';
import 'package:teacher_app/core/theme/app_icons.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;
  bool _isObscured = true;

  void login() {
    setState(() {
      isLoading = true;
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Login Successful")));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.classes, // light blue-grey background
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ── Top header section ──
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(top: 48, bottom: 36),
                decoration: const BoxDecoration(color: AppColors.classes),
                child: Column(
                  children: [
                    // Circle logo
                    Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.card,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.textPrimary.withValues(alpha: 0.5),
                            blurRadius: 12,

                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Image.asset(
                          'assets/img/school_logo.png',
                          height: 150,
                          width: 150,
                        ),
                        // child: Text(
                        //   'DCCP',
                        //   style: TextStyle(
                        //     fontSize: 20,
                        //     fontWeight: FontWeight.bold,
                        //     color: const Color(0xFF1A237E), // deep navy
                        //     letterSpacing: 1.2,
                        //   ),
                        // ),
                        // Alternatively use Image.asset:
                        // child: Image.asset('assets/img/school_logo.png', height: 60),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'DCCP PORTAL',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 3.0,
                        color: const Color.fromARGB(255, 255, 255, 255),
                      ),
                    ),
                  ],
                ),
              ),

              // ── White card body ──
              Container(
                width: double.infinity,
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height * 0.70,
                ),
                decoration: const BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                padding: const EdgeInsets.fromLTRB(28, 36, 28, 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Heading
                    Text('Welcome Back', style: AppTextStyles.headingLarge),
                    const SizedBox(height: 6),
                    Text(
                      'Sign in to your portal account',
                      style: AppTextStyles.caption,
                    ),

                    const SizedBox(height: 32),

                    // ── EMAIL FIELD ──
                    Text('EMAIL ADDRESS', style: AppTextStyles.caption),
                    const SizedBox(height: 8),
                    TextField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      style: const TextStyle(color: Colors.white, fontSize: 15),
                      decoration: InputDecoration(
                        fillColor: AppColors.card,
                        filled: true,
                        hintText: 'youremail@gmail.com',
                        hintStyle: AppTextStyles.captionwhite,
                        prefixIcon: Icon(
                          AppIcons.email,
                          color: AppColors.classes,
                          size: 20,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColors.secondary,
                            width: 1.5,
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 20,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ── PASSWORD FIELD ──
                    Text('PASSWORD', style: AppTextStyles.caption),
                    const SizedBox(height: 8),
                    TextField(
                      controller: passwordController,
                      obscureText: _isObscured,
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 15,
                      ),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: AppColors.card,
                        hintText: 'Enter your password',
                        hintStyle: AppTextStyles.captionwhite,
                        prefixIcon: Icon(
                          AppIcons.password,
                          color: AppColors.classes,
                          size: 20,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isObscured
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: Colors.white,
                            size: 20,
                          ),
                          onPressed: () {
                            setState(() {
                              _isObscured = !_isObscured;
                            });
                          },
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColors.secondary,
                            width: 1.5,
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 20,
                        ),
                      ),
                    ),
                    // ── Forgot Password ──
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          // TODO: navigate to forgot password
                        },
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 0,
                            vertical: 8,
                          ),
                        ),
                        child: Text(
                          'Forgot password?',
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.classes,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    // ── SIGN IN BUTTON ──
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: OutlinedButton(
                        onPressed: isLoading ? null : login,
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(
                            color: AppColors.primary,
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          backgroundColor: AppColors.classes,
                        ),
                        child: isLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Color(0xFF1A237E),
                                  ),
                                ),
                              )
                            : Text(
                                'SIGN IN',
                                style: AppTextStyles.body.copyWith(
                                  color: AppColors.card,
                                ),
                              ),
                      ),
                    ),

                    SizedBox(height: MediaQuery.of(context).size.height * 0.08),

                    // ── Divider with footer label ──
                    Row(
                      children: [
                        Expanded(child: Divider(color: Colors.grey)),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            'Data Center College of the Philippines Baguio City',
                            style: AppTextStyles.captionwhite,
                          ),
                        ),
                        Expanded(child: Divider(color: Colors.grey)),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // ── Copyright ──
                    Center(
                      child: Text(
                        '© 2026 DCCP. All rights reserved.',
                        style: AppTextStyles.captionwhite,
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
