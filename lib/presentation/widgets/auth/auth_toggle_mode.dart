// import 'package:flutter/material.dart';

// class AuthenticationToggleMode extends StatelessWidget {
//   final bool isSignUpMode;
//   final bool isLoading;
//   final VoidCallback onToggle;

//   const AuthenticationToggleMode({
//     super.key,
//     required this.isSignUpMode,
//     required this.isLoading,
//     required this.onToggle,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Text(
//           isSignUpMode ? 'Already have an account?' : 'Don\'t have an account?',
//           style: const TextStyle(color: Colors.black54),
//         ),
//         TextButton(
//           onPressed: isLoading ? null : onToggle,
//           child: Text(
//             isSignUpMode ? 'Sign In' : 'Sign Up',
//             style: const TextStyle(color: Color(0xFF4A90E2)),
//           ),
//         ),
//       ],
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:vistacall/utils/premium_theme.dart';

class AuthenticationToggleMode extends StatelessWidget {
  final bool isSignUpMode;
  final bool isLoading;
  final VoidCallback onToggle;

  const AuthenticationToggleMode({
    super.key,
    required this.isSignUpMode,
    required this.isLoading,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          isSignUpMode ? 'Already have an account?' : 'Don\'t have an account?',
          style: const TextStyle(
            fontSize: 14,
            color: PremiumColors.muted,
          ),
        ),
        TextButton(
          onPressed: isLoading ? null : onToggle,
          style: TextButton.styleFrom(
            foregroundColor: PremiumColors.navy700,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            minimumSize: const Size(0, 40),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            isSignUpMode ? 'Sign In' : 'Sign Up',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: PremiumColors.navy700,
            ),
          ),
        ),
      ],
    );
  }
}