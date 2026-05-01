import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../widgets/profile_avatar.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/submit_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _onSubmit() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Submitted Successfully!'),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _onFabPressed() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('FAB Pressed!'),
        backgroundColor: AppColors.accent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ─── 1. AppBar ───────────────────────────────────────────────
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        centerTitle: true,
        elevation: 4,
        shadowColor: AppColors.primaryDark.withOpacity(0.5),
        title: const Text('Flutter UI Task', style: AppTextStyles.appBarTitle),
      ),

      backgroundColor: AppColors.background,

      // ─── Body ────────────────────────────────────────────────────
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 36),

          // ─── 2. Column layout ───────────────────────────────────
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ─── 3. Image / Profile Avatar ──────────────────────
              const ProfileAvatar(radius: 55, imagePath: 'assets/pro.jpg'),

              const SizedBox(height: 20),

              // ─── 4. Welcome Text ─────────────────────────────────
              const Text(
                'Welcome to Flutter',
                style: AppTextStyles.welcomeTitle,
              ),

              const SizedBox(height: 12),

              // ─── 5. Icon (Star) ──────────────────────────────────
              const Icon(Icons.star, color: AppColors.star, size: 42),

              const SizedBox(height: 32),

              // ─── 6a. Email TextField ──────────────────────────────
              CustomTextField(
                label: 'Email',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
              ),

              const SizedBox(height: 16),

              // ─── 6b. Password TextField ───────────────────────────
              CustomTextField(
                label: 'Password',
                controller: _passwordController,
                obscureText: true,
              ),

              const SizedBox(height: 28),

              // ─── 7. Submit Button ─────────────────────────────────
              SubmitButton(onPressed: _onSubmit),
            ],
          ),
        ),
      ),

      // ─── 8. FloatingActionButton ──────────────────────────────────
      floatingActionButton: FloatingActionButton(
        onPressed: _onFabPressed,
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        elevation: 4,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, size: 20),
      ),
    );
  }
}
