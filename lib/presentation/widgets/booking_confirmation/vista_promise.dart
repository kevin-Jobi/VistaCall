// import 'package:flutter/material.dart';

// class VistaPromise extends StatelessWidget {
//   final ThemeData theme;
//   final ColorScheme colorScheme;

//   const VistaPromise({
//     super.key,
//     required this.theme,
//     required this.colorScheme,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 20),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [
//             colorScheme.secondary.withValues(alpha: .1),
//             colorScheme.secondaryContainer.withValues(alpha: 0.05),
//           ],
//         ),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: colorScheme.secondary.withValues(alpha: 0.3)),
//       ),
//       child: Row(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [colorScheme.secondary, colorScheme.secondaryContainer],
//               ),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Icon(
//               Icons.verified_rounded,
//               color: colorScheme.onSecondary,
//               size: 20,
//             ),
//           ),
//           const SizedBox(width: 12),
//           Text(
//             'VistaCall Promise',
//             style: theme.textTheme.titleMedium?.copyWith(
//               color: colorScheme.secondary,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           const Spacer(),
//           Icon(
//             Icons.info_outline_rounded,
//             color: colorScheme.secondary.withValues(alpha: 0.7),
//             size: 20,
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:vistacall/utils/premium_theme.dart';

class VistaPromise extends StatelessWidget {
  final ThemeData theme;
  final ColorScheme colorScheme;

  const VistaPromise({
    super.key,
    required this.theme,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: PremiumColors.accent.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: PremiumColors.accent.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: PremiumColors.navyGradient,
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.verified_rounded,
              color: PremiumColors.accent,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          const Text(
            'VistaCall Promise',
            style: TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w700,
              color: PremiumColors.navy800,
            ),
          ),
          const Spacer(),
          const Icon(
            Icons.info_outline_rounded,
            color: PremiumColors.navy600,
            size: 20,
          ),
        ],
      ),
    );
  }
}