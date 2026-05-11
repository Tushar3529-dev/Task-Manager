import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:task_manager/util/custome_snack.dart';
import 'package:task_manager/widgets/app_text_field.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

import '../services/auth_service.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    required this.authService,
  });

  final AuthService authService;

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final _emailController =
      TextEditingController();

  final _passwordController =
      TextEditingController();

  bool _isLoading = false;
  bool _obscurePassword = true;

  static const primaryColor =
      Color.fromRGBO(213, 113, 91, 1);

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!
        .validate()) {
      return;
    }

    setState(() => _isLoading = true);

    try {
      await widget.authService.signIn(
        email:
            _emailController.text.trim(),
        password: _passwordController
            .text
            .trim(),
      );
      if (mounted) {
  showTopSnackBar(
    Overlay.of(context),

    const CustomSnackBar.success(
      message: 'Login Successful',

   
    ),
  );
}
    } catch (e) {
      _showError(e.toString());
    } finally {
      if (mounted) {
        setState(
            () => _isLoading = false);
      }
    }
  }

  void _showError(String message) {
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

  void _openSignup() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SignupScreen(
          authService:
              widget.authService,
        ),
      ),
    );
  }

  String? _validateEmail(
      String? value) {
    final email = value?.trim() ?? '';

    final isValid = RegExp(
      r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
    ).hasMatch(email);

    return isValid
        ? null
        : 'Enter valid email';
  }

  String? _validatePassword(
      String? value) {
    if ((value ?? '').length < 6) {
      return 'Password must be at least 6 characters';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xffF8F8F8),

      body: SafeArea(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.symmetric(
            horizontal: 28,
            vertical: 22,
          ),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [
              const SizedBox(height: 20),

              /// APP NAME
              Text(
                'TaskManager',
                style:
                    GoogleFonts.beVietnamPro(
                  fontSize: 28,
                  fontWeight:
                      FontWeight.w800,
                  color: const Color(
                    0xff261C12,
                  ),
                ),
              ),

              const SizedBox(height: 120),

              /// TITLE
              Text(
                'Welcome back!',
                style:
                    GoogleFonts.beVietnamPro(
                  fontSize: 44,
                  fontWeight:
                      FontWeight.w800,
                  color: const Color(
                    0xff261C12,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              /// CREATE ACCOUNT
              Row(
                children: [
                  Text(
                    'New here?',
                    style: GoogleFonts
                        .beVietnamPro(
                      fontSize: 16,
                      color:
                          Colors.black26,
                    ),
                  ),

                  const SizedBox(width: 6),

                  GestureDetector(
                    onTap: _openSignup,
                    child: Text(
                      'Create account',
                      style: GoogleFonts
                          .beVietnamPro(
                        fontSize: 16,
                        fontWeight:
                            FontWeight
                                .w600,
                        color:
                            primaryColor,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 42),

              /// FORM
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    /// EMAIL
                   AppTextField(
  controller: _emailController,
  label: 'Email',
  icon: Icons.mail_outline,
  validator: _validateEmail,
  keyboardType: TextInputType.emailAddress,
),

                    const SizedBox(
                        height: 22),

                    /// PASSWORD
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

                    const SizedBox(
                        height: 14),

                    /// FORGOT PASSWORD
                    Align(
                      alignment:
                          Alignment
                              .centerRight,
                      child: TextButton(
                        onPressed: () {},

                        child: Text(
                          'Forget Password?',

                          style: GoogleFonts
                              .beVietnamPro(
                            color:
                                primaryColor,
                            fontWeight:
                                FontWeight
                                    .w500,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 34),

                    /// LOGIN BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 72,

                      child:
                          ElevatedButton(
                        onPressed:
                            _isLoading
                                ? null
                                : _submit,

                        style:
                            ElevatedButton.styleFrom(
                          backgroundColor:
                              primaryColor,

                          elevation: 0,

                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(
                              28,
                            ),
                          ),
                        ),

                        child: _isLoading
                            ? const CircularProgressIndicator(
                                color: Colors
                                    .white,
                              )
                            : Text(
                                'Login',

                                style: GoogleFonts
                                    .beVietnamPro(
                                  fontSize:
                                      20,
                                  fontWeight:
                                      FontWeight
                                          .w700,
                                  color: Colors
                                      .white,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 42),

              /// DIVIDER
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: Colors
                          .grey.shade300,
                    ),
                  ),

                  Padding(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 14,
                    ),

                    child: Text(
                      'Or Login With',

                      style: GoogleFonts
                          .beVietnamPro(
                        color:
                            Colors.grey,
                        fontSize: 16,
                        fontWeight:
                            FontWeight
                                .w500,
                      ),
                    ),
                  ),

                  Expanded(
                    child: Divider(
                      color: Colors
                          .grey.shade300,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 34),

              /// SOCIAL BUTTONS
              Row(
                mainAxisAlignment:
                    MainAxisAlignment
                        .spaceEvenly,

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
            ],
          ),
        ),
      ),
    );
  }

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
}