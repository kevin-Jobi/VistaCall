// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:vistacall/bloc/auth/auth_bloc.dart';
// import 'package:vistacall/bloc/auth/auth_event.dart';
// import 'package:vistacall/utils/constants.dart';

// class AuthButtons extends StatelessWidget {
//   final GlobalKey<FormState> formKey;
//   final TextEditingController emailController;
//   final TextEditingController passwordController;
//   final bool isLoading;
//   final bool isSignUpMode;

//   const AuthButtons({
//     super.key,
//     required this.formKey,
//     required this.emailController,
//     required this.passwordController,
//     required this.isLoading,
//     required this.isSignUpMode,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // Email/Password Auth Button
//         SizedBox(
//           width: double.infinity,
//           child: ElevatedButton(
//             onPressed: isLoading
//                 ? null
//                 : () {
//                     if (formKey.currentState!.validate()) {
//                       _handleEmailPasswordAuth(context);
//                     }
//                   },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: AppConstants.primaryColor,
//               padding: const EdgeInsets.symmetric(vertical: 12),
//             ),
//             child: isLoading
//                 ? const CircularProgressIndicator(color: Colors.white)
//                 : Text(isSignUpMode ? 'Sign Up' : 'Sign In'),
//           ),
//         ),
//         const SizedBox(height: 16),
//         // Google Auth Button
//         SizedBox(
//           width: double.infinity,
//           child: OutlinedButton.icon(
//             onPressed: isLoading ? null : () => _handleGoogleAuth(context),
//             icon: _buildGoogleIcon(),
//             label: Text(
//               'Sign ${isSignUpMode ? 'Up' : 'In'} with Google',
//               style: const TextStyle(color: Colors.black),
//             ),
//             style: OutlinedButton.styleFrom(
//               padding: const EdgeInsets.symmetric(vertical: 12),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildGoogleIcon() {
//     return Image.asset(
//       'assets/images/google_logo.png',
//       height: 24,
//       width: 24,
//       errorBuilder: (context, error, stackTrace) => const Icon(
//         Icons.error,
//         size: 24,
//         color: Colors.red,
//       ),
//     );
//   }

//   void _handleEmailPasswordAuth(BuildContext context) {
//     final bloc = context.read<AuthBloc>();
//     final email = emailController.text.trim();
//     final password = passwordController.text.trim();

//     if (isSignUpMode) {
//       bloc.add(AuthSignUp(email, password));
//     } else {
//       bloc.add(AuthSignIn(email, password));
//     }
//   }

//   void _handleGoogleAuth(BuildContext context) {
//     context.read<AuthBloc>().add(const AuthSignInWithGoogle());
//   }
// }



import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vistacall/bloc/auth/auth_bloc.dart';
import 'package:vistacall/bloc/auth/auth_event.dart';
import 'package:vistacall/utils/premium_theme.dart';

class AuthButtons extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool isLoading;
  final bool isSignUpMode;

  const AuthButtons({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.isLoading,
    required this.isSignUpMode,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Email/Password Auth Button
        Container(
          width: double.infinity,
          height: 54,
          decoration: BoxDecoration(
            gradient: PremiumColors.navyGradient,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: PremiumColors.accent.withValues(alpha: 0.35),
              width: 0.8,
            ),
            boxShadow: [
              BoxShadow(
                color: PremiumColors.navy800
                    .withValues(alpha: isLoading ? 0.12 : 0.30),
                blurRadius: 16,
                offset: const Offset(0, 8),
                spreadRadius: -3,
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: isLoading
                  ? null
                  : () {
                      if (formKey.currentState!.validate()) {
                        _handleEmailPasswordAuth(context);
                      }
                    },
              child: Center(
                child: isLoading
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          color: PremiumColors.accent,
                          strokeWidth: 3,
                        ),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            isSignUpMode ? 'Sign Up' : 'Sign In',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.3,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(Icons.arrow_forward_rounded,
                              color: PremiumColors.accent, size: 19),
                        ],
                      ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 18),
        // Divider
        Row(
          children: [
            Expanded(child: Container(height: 1, color: PremiumColors.line)),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                'OR',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.4,
                  color: PremiumColors.muted,
                ),
              ),
            ),
            Expanded(child: Container(height: 1, color: PremiumColors.line)),
          ],
        ),
        const SizedBox(height: 18),
        // Google Auth Button
        SizedBox(
          width: double.infinity,
          height: 54,
          child: OutlinedButton.icon(
            onPressed: isLoading ? null : () => _handleGoogleAuth(context),
            icon: _buildGoogleIcon(),
            label: Text(
              'Sign ${isSignUpMode ? 'Up' : 'In'} with Google',
              style: const TextStyle(
                color: PremiumColors.ink,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            style: OutlinedButton.styleFrom(
              backgroundColor: Colors.white,
              side: const BorderSide(color: PremiumColors.line, width: 1.2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGoogleIcon() {
    return Image.asset(
      'assets/images/google_logo.png',
      height: 24,
      width: 24,
      errorBuilder: (context, error, stackTrace) => const Icon(
        Icons.account_circle_outlined,
        size: 24,
        color: PremiumColors.navy700,
      ),
    );
  }

  void _handleEmailPasswordAuth(BuildContext context) {
    final bloc = context.read<AuthBloc>();
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (isSignUpMode) {
      bloc.add(AuthSignUp(email, password));
    } else {
      bloc.add(AuthSignIn(email, password));
    }
  }

  void _handleGoogleAuth(BuildContext context) {
    context.read<AuthBloc>().add(const AuthSignInWithGoogle());
  }
}