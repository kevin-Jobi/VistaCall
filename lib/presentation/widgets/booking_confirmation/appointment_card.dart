// import 'package:flutter/material.dart';
// import '../../../viewmodels/booking_confirmation_viewmodel.dart';

// class AppointmentCard extends StatelessWidget {
//   final BookingConfirmationViewModel viewModel;
//   final ThemeData theme;
//   final ColorScheme colorScheme;

//   const AppointmentCard({
//     super.key,
//     required this.viewModel,
//     required this.theme,
//     required this.colorScheme,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 20),
//       decoration: _buildCardDecoration(colorScheme),
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildSectionHeader(theme, colorScheme),
//             const SizedBox(height: 16),
//             _buildAppointmentTimeContainer(theme, colorScheme),
//           ],
//         ),
//       ),
//     );
//   }

//   BoxDecoration _buildCardDecoration(ColorScheme colorScheme) {
//     return BoxDecoration(
//       color: colorScheme.surface,
//       borderRadius: BorderRadius.circular(20),
//       boxShadow: [
//         BoxShadow(
//           color: colorScheme.primary.withValues(alpha: .1),
//           blurRadius: 20,
//           offset: const Offset(0, 8),
//         ),
//       ],
//     );
//   }

//   Widget _buildSectionHeader(ThemeData theme, ColorScheme colorScheme) {
//     return Row(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(10),
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [colorScheme.secondary, colorScheme.secondaryContainer],
//             ),
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Icon(Icons.access_time_rounded, 
//               color: colorScheme.onSecondary, size: 20),
//         ),
//         const SizedBox(width: 12),
//         Text(
//           'Appointment Time',
//           style: theme.textTheme.titleLarge?.copyWith(
//             fontWeight: FontWeight.w600,
//             color: colorScheme.onSurface,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildAppointmentTimeContainer(ThemeData theme, ColorScheme colorScheme) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [colorScheme.tertiaryContainer, 
//                   colorScheme.tertiaryContainer.withValues(alpha: 0.3)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: colorScheme.outlineVariant),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _buildAppointmentDateRow(theme, colorScheme),
//           const SizedBox(height: 8),
//           _buildTimeDifferenceRow(theme, colorScheme),
//         ],
//       ),
//     );
//   }

//   Widget _buildAppointmentDateRow(ThemeData theme, ColorScheme colorScheme) {
//     return Row(
//       children: [
//         Icon(Icons.calendar_today_rounded, size: 18, 
//             color: colorScheme.onTertiaryContainer),
//         const SizedBox(width: 8),
//         Expanded(
//           child: Text(
//             viewModel.formatAppointmentTime(),
//             style: theme.textTheme.titleMedium?.copyWith(
//               color: colorScheme.onTertiaryContainer,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildTimeDifferenceRow(ThemeData theme, ColorScheme colorScheme) {
//     return Row(
//       children: [
//         Icon(Icons.timer_outlined, size: 18, color: colorScheme.onSurfaceVariant),
//         const SizedBox(width: 8),
//         Text(
//           viewModel.getTimeDifference(),
//           style: theme.textTheme.bodyMedium?.copyWith(
//             color: colorScheme.onSurfaceVariant,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ],
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:vistacall/utils/premium_theme.dart';
import '../../../viewmodels/booking_confirmation_viewmodel.dart';

class AppointmentCard extends StatelessWidget {
  final BookingConfirmationViewModel viewModel;
  final ThemeData theme;
  final ColorScheme colorScheme;

  const AppointmentCard({
    super.key,
    required this.viewModel,
    required this.theme,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: _buildCardDecoration(),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader(),
            const SizedBox(height: 16),
            _buildAppointmentTimeContainer(),
          ],
        ),
      ),
    );
  }

  BoxDecoration _buildCardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: PremiumColors.line),
      boxShadow: PremiumColors.softShadow(0.07),
    );
  }

  Widget _buildSectionHeader() {
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            gradient: PremiumColors.navyGradient,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Icons.access_time_rounded,
              color: PremiumColors.accent, size: 20),
        ),
        const SizedBox(width: 12),
        const Text(
          'Appointment Time',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.2,
            color: PremiumColors.ink,
          ),
        ),
      ],
    );
  }

  Widget _buildAppointmentTimeContainer() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: PremiumColors.navyGradient,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: PremiumColors.accent.withValues(alpha: 0.35),
          width: 0.8,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAppointmentDateRow(),
          const SizedBox(height: 10),
          _buildTimeDifferenceRow(),
        ],
      ),
    );
  }

  Widget _buildAppointmentDateRow() {
    return Row(
      children: [
        const Icon(Icons.calendar_today_rounded,
            size: 18, color: PremiumColors.accent),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            viewModel.formatAppointmentTime(),
            style: const TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTimeDifferenceRow() {
    return Row(
      children: [
        Icon(Icons.timer_outlined,
            size: 18, color: Colors.white.withValues(alpha: 0.65)),
        const SizedBox(width: 10),
        Text(
          viewModel.getTimeDifference(),
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w500,
            color: Colors.white.withValues(alpha: 0.75),
          ),
        ),
      ],
    );
  }
}