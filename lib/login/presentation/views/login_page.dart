import 'package:apps/core/resources/app_colors.dart';
import 'package:apps/core/resources/app_routes.dart';
import 'package:apps/core/utils/enums.dart';
import 'package:apps/login/presentation/controllers/login_auth_bloc/login_auth_bloc_bloc.dart';
import 'package:apps/login/presentation/controllers/login_auth_bloc/login_auth_bloc_event.dart';
import 'package:apps/login/presentation/controllers/login_auth_bloc/login_auth_bloc_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    // Auto-fill untuk testing
    emailController.text = 'admin@gmail.com';
    passwordController.text = 'rahasia';
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _submitLogin() {
    if (_formKey.currentState!.validate()) {
      // Trigger login event
      context.read<LoginAuthBloc>().add(
            LoginRequestedEvent(
              email: emailController.text.trim(),
              password: passwordController.text.trim(),
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginAuthBloc, LoginAuthState>(
      listener: (context, state) {
        if (state.status == RequestStatus.loaded) {
          // Login success - navigate to home
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message ?? 'Login successful!'),
              backgroundColor: AppColors.success,
            ),
          );
          context.go(AppRouter.homeRoutee);
        } else if (state.status == RequestStatus.error) {
          // Login error
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message ?? 'Login failed!'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF0C1118),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 30),

                  // Title
                  const Text(
                    "Sign In",
                    style: TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    "Hi Welcome back, you've been missed",
                    style: TextStyle(
                      color: AppColors.primaryText,
                      fontSize: 14,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Email field
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Email",
                      style: TextStyle(color: AppColors.primaryText),
                    ),
                  ),

                  const SizedBox(height: 6),

                  TextFormField(
                    controller: emailController,
                    style: const TextStyle(color: AppColors.secondaryText),
                    decoration: InputDecoration(
                      hintText: "Enter Your Email",
                      hintStyle: const TextStyle(color: AppColors.primaryText),
                      filled: true,
                      fillColor: const Color(0xFF2A2D34),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      if (!value.contains('@')) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  // Password field
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Password",
                      style: TextStyle(color: AppColors.primaryText),
                    ),
                  ),

                  const SizedBox(height: 6),

                  TextFormField(
                    controller: passwordController,
                    obscureText: true,
                    style: const TextStyle(color: AppColors.secondaryText),
                    decoration: InputDecoration(
                      hintText: "Enter Your Password",
                      hintStyle: const TextStyle(color: AppColors.primaryText),
                      filled: true,
                      fillColor: const Color(0xFF2A2D34),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 10),

                  // Forgot Password
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () {
                        // TODO: Navigate to forgot password
                      },
                      child: const Text(
                        "Forgot Password?",
                        style: TextStyle(
                          color: AppColors.forgotPassword,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Login Button dengan BlocBuilder
                  BlocBuilder<LoginAuthBloc, LoginAuthState>(
                    builder: (context, state) {
                      return SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          // ✅ HANYA disable ketika loading
                          onPressed: state.status == RequestStatus.loading
                              ? null
                              : _submitLogin,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.forgotPassword,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: state.status == RequestStatus.loading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    color: AppColors.black,
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Text(
                                  "Sign In",
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 35),

                  // Sign Up Link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Don't Have Any account? ",
                        style: TextStyle(color: AppColors.primaryText),
                      ),
                      GestureDetector(
                        onTap: () {
                          // TODO: Navigate to sign up page
                        },
                        child: const Text(
                          "Sign Up",
                          style: TextStyle(
                            color: AppColors.forgotPassword,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
