// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:vistacall/bloc/auth/auth_bloc.dart';
// import 'package:vistacall/bloc/auth/auth_event.dart';
// import 'package:vistacall/bloc/auth/auth_state.dart';
// import 'package:vistacall/presentation/widgets/auth/auth_image_header.dart';
// import 'package:vistacall/presentation/widgets/auth/auth_buttons.dart';
// import 'package:vistacall/presentation/widgets/auth/auth_toggle_mode.dart';
// import 'package:vistacall/presentation/widgets/custom_widgets/custom_textfield.dart';

// class AuthForm extends StatefulWidget {
//   const AuthForm({super.key});

//   @override
//   State<AuthForm> createState() => _AuthFormState();
// }

// class _AuthFormState extends State<AuthForm> {
//   final _formKey = GlobalKey<FormState>();
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();

//   @override
//   void dispose() {
//     _emailController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<AuthBloc, AuthState>(
//       builder: (context, state) {
//         return SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
//             child: Form(
//               key: _formKey,
//               child: Column(
//                 children: [
//                   AuthImageHeader(isSignUpMode: state.isSignUpMode),
//                   const SizedBox(height: 40),
//                   _buildTitle(state.isSignUpMode),
//                   const SizedBox(height: 20),
//                   _buildEmailField(state),
//                   const SizedBox(height: 16),
//                   _buildPasswordField(state),
//                   const SizedBox(height: 16),
//                   if (!state.isSignUpMode) _buildForgotPassword(state),
//                   const SizedBox(height: 16),
//                   AuthButtons(
//                     formKey: _formKey,
//                     emailController: _emailController,
//                     passwordController: _passwordController,
//                     isLoading: state.isLoading,
//                     isSignUpMode: state.isSignUpMode,
//                   ),
//                   const SizedBox(height: 16),
//                   AuthenticationToggleMode(
//                     isSignUpMode: state.isSignUpMode,
//                     isLoading: state.isLoading,
//                     onToggle: _handleToggleAuthMode,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   void _handleToggleAuthMode() {
//     _formKey.currentState?.reset();
//     _emailController.clear();
//     _passwordController.clear();
//     context.read<AuthBloc>().add(const AuthToggleMode());
//   }

//   Widget _buildTitle(bool isSignUpMode) {
//     return Text(
//       isSignUpMode ? 'Create New Account' : 'Welcome Back!',
//       style: const TextStyle(
//         fontSize: 24,
//         fontWeight: FontWeight.bold,
//         color: Color(0xFF1A3C34),
//       ),
//     );
//   }

//   Widget _buildEmailField(AuthState state) {
//     return CustomTextField(
//       controller: _emailController,
//       labelText: 'Enter Email',
//       hintText: 'example@email.com',
//       prefixIcon: Icons.email,
//       keyboardType: TextInputType.emailAddress,
//       isRequired: true,
//       validator: (value) {
//         if (value == null || value.isEmpty) {
//           return 'Email is required';
//         }
//         if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
//           return 'Enter a valid email address';
//         }
//         return null;
//       },
//     );
//   }

//   Widget _buildPasswordField(AuthState state) {
//     return CustomTextField(
//       controller: _passwordController,
//       labelText: 'Enter Password',
//       hintText: 'At least 6 characters',
//       prefixIcon: Icons.lock,
//       obscureText: !state.isPasswordVisible,
//       showVisibilityToggle: true,
//       isPasswordVisible: state.isPasswordVisible,
//       isRequired: true,
//       onVisibilityToggle: () {
//         context.read<AuthBloc>().add(const AuthTogglePasswordVisibility());
//       },
//       validator: (value) {
//         if (value == null || value.isEmpty) {
//           return 'Password is required';
//         }
//         if (value.length < 6) {
//           return 'Password must be at least 6 characters';
//         }
//         if (state.isSignUpMode &&
//             !RegExp(r'^(?=.*[A-Za-z])(?=.*\d)').hasMatch(value)) {
//           return 'Password should contain letters and numbers';
//         }
//         return null;
//       },
//     );
//   }

//   Widget _buildForgotPassword(AuthState state) {
//     return Align(
//       alignment: Alignment.centerRight,
//       child: TextButton(
//         onPressed: state.isLoading
//             ? null
//             : () {
//                 if (_emailController.text.isNotEmpty) {
//                   context.read<AuthBloc>().add(
//                         AuthResetPassword(_emailController.text.trim()),
//                       );
//                 }
//               },
//         child: const Text(
//           'Forgot Password?',
//           style: TextStyle(color: Color(0xFF4A90E2)),
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vistacall/bloc/auth/auth_bloc.dart';
import 'package:vistacall/bloc/auth/auth_event.dart';
import 'package:vistacall/bloc/auth/auth_state.dart';
import 'package:vistacall/presentation/widgets/auth/auth_buttons.dart';
import 'package:vistacall/presentation/widgets/auth/auth_toggle_mode.dart';
import 'package:vistacall/utils/premium_theme.dart';

class AuthForm extends StatefulWidget {
  const AuthForm({super.key});

  @override
  State<AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<AuthForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return Container(
          color: PremiumColors.surface,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 56, 24, 40),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    _buildBrandHeader(),
                    const SizedBox(height: 32),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(color: PremiumColors.line),
                        boxShadow: PremiumColors.softShadow(0.08),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildTitle(state.isSignUpMode),
                          const SizedBox(height: 6),
                          Text(
                            state.isSignUpMode
                                ? 'Join VistaCall to book trusted doctors'
                                : 'Sign in to continue',
                            style: const TextStyle(
                              fontSize: 13.5,
                              color: PremiumColors.muted,
                            ),
                          ),
                          const SizedBox(height: 24),
                          _buildEmailField(state),
                          const SizedBox(height: 16),
                          _buildPasswordField(state),
                          if (!state.isSignUpMode) _buildForgotPassword(state),
                          const SizedBox(height: 20),
                          AuthButtons(
                            formKey: _formKey,
                            emailController: _emailController,
                            passwordController: _passwordController,
                            isLoading: state.isLoading,
                            isSignUpMode: state.isSignUpMode,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    AuthenticationToggleMode(
                      isSignUpMode: state.isSignUpMode,
                      isLoading: state.isLoading,
                      onToggle: _handleToggleAuthMode,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _handleToggleAuthMode() {
    _formKey.currentState?.reset();
    _emailController.clear();
    _passwordController.clear();
    context.read<AuthBloc>().add(const AuthToggleMode());
  }

  Widget _buildBrandHeader() {
    return Column(
      children: [
        Container(
          width: 86,
          height: 86,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: PremiumColors.headerGradient,
            border: Border.all(color: PremiumColors.accent, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: PremiumColors.navy800.withValues(alpha: 0.30),
                blurRadius: 26,
                offset: const Offset(0, 12),
                spreadRadius: -4,
              ),
            ],
          ),
          child: Center(
            child: Transform.scale(
              scale: 1.8,
              child: Image.asset(
                'assets/images/logo.png',
                width: 58,
                height: 58,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'VistaCall',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.4,
            color: PremiumColors.ink,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'HEALTHCARE PLATFORM',
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.6,
            color: PremiumColors.muted,
          ),
        ),
      ],
    );
  }

  Widget _buildTitle(bool isSignUpMode) {
    return Text(
      isSignUpMode ? 'Create New Account' : 'Welcome Back!',
      style: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.4,
        color: PremiumColors.ink,
      ),
    );
  }

  Widget _buildEmailField(AuthState state) {
    return _PremiumTextField(
      controller: _emailController,
      labelText: 'Enter Email',
      hintText: 'example@email.com',
      prefixIcon: Icons.email_outlined,
      keyboardType: TextInputType.emailAddress,
      isRequired: true,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Email is required';
        }
        if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
          return 'Enter a valid email address';
        }
        return null;
      },
    );
  }

  Widget _buildPasswordField(AuthState state) {
    return _PremiumTextField(
      controller: _passwordController,
      labelText: 'Enter Password',
      hintText: 'At least 6 characters',
      prefixIcon: Icons.lock_outline_rounded,
      obscureText: !state.isPasswordVisible,
      showVisibilityToggle: true,
      isPasswordVisible: state.isPasswordVisible,
      isRequired: true,
      onVisibilityToggle: () {
        context.read<AuthBloc>().add(const AuthTogglePasswordVisibility());
      },
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Password is required';
        }
        if (value.length < 6) {
          return 'Password must be at least 6 characters';
        }
        if (state.isSignUpMode &&
            !RegExp(r'^(?=.*[A-Za-z])(?=.*\d)').hasMatch(value)) {
          return 'Password should contain letters and numbers';
        }
        return null;
      },
    );
  }

  Widget _buildForgotPassword(AuthState state) {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: state.isLoading
            ? null
            : () {
                if (_emailController.text.isNotEmpty) {
                  context.read<AuthBloc>().add(
                        AuthResetPassword(_emailController.text.trim()),
                      );
                }
              },
        style: TextButton.styleFrom(
          foregroundColor: PremiumColors.navy600,
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: const Text(
          'Forgot Password?',
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
            color: PremiumColors.navy600,
          ),
        ),
      ),
    );
  }
}

/// Same inputs as CustomTextField (controller, validator, obscure/visibility
/// toggle, required marker) in the premium look. Used only on this form.
class _PremiumTextField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final String hintText;
  final IconData prefixIcon;
  final TextInputType? keyboardType;
  final bool obscureText;
  final bool showVisibilityToggle;
  final bool isPasswordVisible;
  final bool isRequired;
  final VoidCallback? onVisibilityToggle;
  final String? Function(String?)? validator;

  const _PremiumTextField({
    required this.controller,
    required this.labelText,
    required this.hintText,
    required this.prefixIcon,
    this.keyboardType,
    this.obscureText = false,
    this.showVisibilityToggle = false,
    this.isPasswordVisible = false,
    this.isRequired = false,
    this.onVisibilityToggle,
    this.validator,
  });

  OutlineInputBorder _border(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: color, width: width),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 2, bottom: 8),
          child: Text.rich(
            TextSpan(
              text: labelText,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: PremiumColors.ink,
              ),
              children: [
                if (isRequired)
                  const TextSpan(
                    text: ' *',
                    style: TextStyle(color: PremiumColors.accent),
                  ),
              ],
            ),
          ),
        ),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          validator: validator,
          cursorColor: PremiumColors.accent,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: PremiumColors.ink,
          ),
          // Every border state set explicitly so a global input theme
          // can't override the design.
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(
              fontSize: 14.5,
              color: PremiumColors.muted.withValues(alpha: 0.7),
            ),
            filled: true,
            fillColor: PremiumColors.surface,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            prefixIcon: Icon(prefixIcon, color: PremiumColors.navy600, size: 20),
            suffixIcon: showVisibilityToggle
                ? IconButton(
                    onPressed: onVisibilityToggle,
                    icon: Icon(
                      isPasswordVisible
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: PremiumColors.muted,
                      size: 20,
                    ),
                  )
                : null,
            errorStyle: const TextStyle(
              fontSize: 12,
              color: PremiumColors.danger,
            ),
            border: _border(PremiumColors.line),
            enabledBorder: _border(PremiumColors.line),
            disabledBorder: _border(PremiumColors.line),
            focusedBorder:
                _border(PremiumColors.accent.withValues(alpha: 0.9), 1.4),
            errorBorder: _border(PremiumColors.danger.withValues(alpha: 0.6)),
            focusedErrorBorder: _border(PremiumColors.danger, 1.4),
          ),
        ),
      ],
    );
  }
}