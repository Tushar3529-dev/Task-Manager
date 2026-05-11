import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_manager/util/custome_snack.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

import '../services/auth_service.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_action_button.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key, required this.authService});

  final AuthService authService;

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isLoading = true);
    try {
      await widget.authService.signUp(
        email: _emailController.text,
        password: _passwordController.text,
      );
      if (mounted) {
  showTopSnackBar(
    Overlay.of(context),

    const CustomSnackBar.success(
      message:
          'Account created successfully',

  
    ),
  );

  Future.delayed(
    const Duration(milliseconds: 700),
    () {
      Navigator.of(context).pop();
    },
  );
}
    } catch (error) {
      _showError(error.toString());
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _showError(String message) {
  if (!mounted) {
    return;
  }

  showTopSnackBar(
    Overlay.of(context),

    CustomSnackBar.error(
      message: message.replaceFirst(
        'Exception: ',
        '',
      ),


    ),
  );
}


@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: const Color(0xFFF8F8F8),
    body: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: 28,
          vertical: 24,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [

              /// APP NAME
              Text(
                "TaskManager",
                style: GoogleFonts.beVietnamPro(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 70),

              /// STEP TEXT
              Text(
                "Signup",
                style: GoogleFonts.beVietnamPro(
                  fontSize: 18,
                  color: Colors.black45,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 10),

              /// TITLE
              Text(
                "Welcome!",
                style: GoogleFonts.beVietnamPro(
                  fontSize: 44,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF261C12),
                ),
              ),

              const SizedBox(height: 30),

              /// SOCIAL BUTTONS
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [
               _socialButton(
  image: 'assets/logo/google.png',
),
                  _socialButton(
                    image: 'assets/logo/apple.png',
                  ),
                  _socialButton(
                    image: 'assets/logo/facebook.png',
                  ),
                ],
              ),

              const SizedBox(height: 28),

              /// DIVIDER
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: Colors.grey.shade300,
                    ),
                  ),

                  Padding(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 14,
                    ),
                    child: Text(
                      "or signup with",
                      style:
                          GoogleFonts.beVietnamPro(
                        fontSize: 18,
                        color: Colors.black54,
                      ),
                    ),
                  ),

                  Expanded(
                    child: Divider(
                      color: Colors.grey.shade300,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              /// EMAIL FIELD
             AppTextField(
  controller: _emailController,
  label: 'Email',
  icon: Icons.mail_outline,
  validator: _validateEmail,
  keyboardType: TextInputType.emailAddress,
),

              const SizedBox(height: 18),

              /// PASSWORD FIELD
            AppTextField(
  controller: _passwordController,
  label: 'Password',
  icon: Icons.lock_outline,
  validator: _validatePassword,
  obscureText: _obscurePassword,
  suffixIcon: IconButton(
    onPressed: () {
      setState(() {
        _obscurePassword =
            !_obscurePassword;
      });
    },
    icon: Icon(
      _obscurePassword
          ? Icons.visibility_off_outlined
          : Icons.visibility_outlined,
      color: Colors.black38,
    ),
  ),
),

              const SizedBox(height: 18),

              /// CONFIRM PASSWORD
             AppTextField(
  controller: _confirmPasswordController,
  label: 'Re-enter Password',
  icon: Icons.verified_user_outlined,
  validator: _validateConfirmPassword,
  obscureText: _obscurePassword,
),

              const SizedBox(height: 38),

              /// BOTTOM BUTTONS
              Row(
                children: [

                  /// LOGIN
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "Login",
                      style:
                          GoogleFonts.beVietnamPro(
                        fontSize: 20,
                        decoration:
                            TextDecoration
                                .underline,
                        fontWeight:
                            FontWeight.w700,
                        color:
                            const Color(0xFF261C12),
                      ),
                    ),
                  ),

                  const SizedBox(width: 18),

                  /// SIGNUP BUTTON
                  Expanded(
                    child: SizedBox(
                      height: 72,
                      child: ElevatedButton(
                        onPressed: _isLoading
                            ? null
                            : _submit,
                        style:
                            ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color(
                            0xFFD5715B,
                          ),
                          elevation: 0,
                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius
                                    .circular(
                              24,
                            ),
                          ),
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                height: 24,
                                width: 24,
                                child:
                                    CircularProgressIndicator(
                                  color:
                                      Colors
                                          .white,
                                  strokeWidth:
                                      2,
                                ),
                              )
                            : Text(
                                "Continue",
                                style:
                                    GoogleFonts.beVietnamPro(
                                  fontSize: 28,
                                  fontWeight:
                                      FontWeight
                                          .w700,
                                  color: Colors
                                      .white,
                                ),
                              ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

// The social button widget used in the signup screen
Widget _socialButton({
  required String image,
  VoidCallback? onTap,
}) {
  return GestureDetector(
    onTap: onTap,

    child: Container(
      width: 100,
      height: 74,

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(24),

        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),

      child: Center(
        child: Image.asset(
          image,
          width: 34,
          height: 34,
          fit: BoxFit.contain,
        ),
      ),
    ),
  );
}

// VALIDATION METHODS
  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    final isValid = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email);
    return isValid ? null : 'Enter a valid email.';
  }

  String? _validatePassword(String? value) {
    if ((value ?? '').length < 6) {
      return 'Password must be at least 6 characters.';
    }
    return null;
  }

  String? _validateConfirmPassword(String? value) {
    if (value != _passwordController.text) {
      return 'Passwords do not match.';
    }
    return null;
  }
}
