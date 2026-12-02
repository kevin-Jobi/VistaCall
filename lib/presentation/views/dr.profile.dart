


// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:vistacall/data/models/doctor.dart';
// import 'package:vistacall/presentation/views/book_appointment.dart';
// import 'package:vistacall/presentation/widgets/drprofile/dr_card.dart';
// import 'package:vistacall/presentation/widgets/drprofile/drdetails.dart';
// import 'package:vistacall/presentation/widgets/drprofile/dr_profile_app_bar.dart';
// import 'package:vistacall/presentation/widgets/drprofile/dr_profile_reviews_section.dart';
// import 'package:vistacall/viewmodels/favorite_viewmodel.dart';

// class Drprofile extends StatelessWidget {
//   final DoctorModel doctor;
//   const Drprofile({super.key, required this.doctor});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final colorScheme = theme.colorScheme;

//     return Consumer<FavoriteViewModel>(
//       builder: (context, favoriteViewModel, child) {
//         return Scaffold(
//           backgroundColor: colorScheme.background,
//           appBar: DrProfileAppBar(
//             doctor: doctor,
//             favoriteViewModel: favoriteViewModel,
//           ),
//           body: Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   if (favoriteViewModel.error != null)
//                     Padding(
//                       padding: const EdgeInsets.only(bottom: 16.0),
//                       child: Text(
//                         favoriteViewModel.error!,
//                         style: theme.textTheme.bodyMedium?.copyWith(
//                           color: colorScheme.error,
//                         ),
//                       ),
//                     ),
//                   DrCard(doctor: doctor),
//                   const SizedBox(height: 25),
//                   Drdetails(doctor: doctor),
//                   const SizedBox(height: 40),
//                   Padding(
//                     padding: const EdgeInsets.only(left: 19),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Working Days',
//                           style: theme.textTheme.titleMedium?.copyWith(
//                             fontWeight: FontWeight.bold,
//                             color: colorScheme.onSurface,
//                           ),
//                         ),
//                         const SizedBox(height: 10),
//                         Text(
//                           _safeCastToStringList(doctor.availability['availableDays']).join(', ') ??
//                               'Not available',
//                           style: theme.textTheme.bodyMedium?.copyWith(
//                             color: colorScheme.onSurfaceVariant,
//                           ),
//                         ),
//                         const SizedBox(height: 20),
//                         Text(
//                           'Consultation Fee',
//                           style: theme.textTheme.titleMedium?.copyWith(
//                             fontWeight: FontWeight.bold,
//                             color: colorScheme.onSurface,
//                           ),
//                         ),
//                         Text(
//                           'Rs:${doctor.availability['fees'] ?? 'N/A'}',
//                           style: theme.textTheme.bodyMedium?.copyWith(
//                             color: colorScheme.onSurfaceVariant,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 25),
//                   DrProfileReviewsSection(doctor: doctor),
//                   const SizedBox(height: 20),
//                   Padding(
//                     padding: const EdgeInsets.all(3),
//                     child: SizedBox(
//                       height: 50,
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: colorScheme.primary,
//                           foregroundColor: colorScheme.onPrimary,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                         ),
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) => BookAppointment(doctor: doctor),
//                             ),
//                           );
//                           print('Button Pressed!');
//                         },
//                         child: Text(
//                           'Book Appointment',
//                           style: theme.textTheme.labelLarge?.copyWith(
//                             color: colorScheme.onPrimary,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   List<String> _safeCastToStringList(dynamic value) {
//     if (value is List) {
//       return value.map((e) => e.toString()).toList();
//     }
//     return [];
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vistacall/data/models/doctor.dart';
import 'package:vistacall/presentation/views/book_appointment.dart';
import 'package:vistacall/presentation/widgets/drprofile/dr_card.dart';
import 'package:vistacall/presentation/widgets/drprofile/drdetails.dart';
import 'package:vistacall/presentation/widgets/drprofile/dr_profile_app_bar.dart';
import 'package:vistacall/presentation/widgets/drprofile/dr_profile_reviews_section.dart';
import 'package:vistacall/utils/premium_theme.dart';
import 'package:vistacall/viewmodels/favorite_viewmodel.dart';

class Drprofile extends StatelessWidget {
  final DoctorModel doctor;
  const Drprofile({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Consumer<FavoriteViewModel>(
      builder: (context, favoriteViewModel, child) {
        return Scaffold(
          backgroundColor: PremiumColors.surface,
          appBar: DrProfileAppBar(
            doctor: doctor,
            favoriteViewModel: favoriteViewModel,
          ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (favoriteViewModel.error != null)
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 16.0),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: PremiumColors.danger.withValues(alpha: 0.07),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                          color: PremiumColors.danger.withValues(alpha: 0.25)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.error_outline_rounded,
                            color: PremiumColors.danger, size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            favoriteViewModel.error!,
                            style: const TextStyle(
                              fontSize: 13.5,
                              color: PremiumColors.danger,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                DrCard(doctor: doctor),
                const SizedBox(height: 18),
                Drdetails(doctor: doctor),
                const SizedBox(height: 22),
                _buildScheduleCard(),
                const SizedBox(height: 28),
                DrProfileReviewsSection(doctor: doctor),
                const SizedBox(height: 24),
                _buildBookButton(context),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildScheduleCard() {
    final days = _safeCastToStringList(doctor.availability['availableDays']);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: PremiumColors.line),
        boxShadow: PremiumColors.softShadow(0.06),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _iconTile(Icons.calendar_month_outlined),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Working Days',
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                        color: PremiumColors.ink,
                      ),
                    ),
                    const SizedBox(height: 10),
                    if (days.isEmpty)
                      const Text(
                        'Not available',
                        style: TextStyle(
                            fontSize: 13.5, color: PremiumColors.muted),
                      )
                    else
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final day in days)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: PremiumColors.navy800
                                    .withValues(alpha: 0.07),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                day,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: PremiumColors.navy700,
                                ),
                              ),
                            ),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(height: 1, color: PremiumColors.line),
          const SizedBox(height: 16),
          Row(
            children: [
              _iconTile(Icons.payments_outlined),
              const SizedBox(width: 14),
              const Expanded(
                child: Text(
                  'Consultation Fee',
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                    color: PremiumColors.ink,
                  ),
                ),
              ),
              Text(
                'Rs:${doctor.availability['fees'] ?? 'N/A'}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: PremiumColors.navy800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _iconTile(IconData icon) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: PremiumColors.navy800.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(icon, color: PremiumColors.navy700, size: 22),
    );
  }

  Widget _buildBookButton(BuildContext context) {
    return Container(
      height: 56,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: PremiumColors.navyGradient,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: PremiumColors.navy800.withValues(alpha: 0.30),
            blurRadius: 16,
            offset: const Offset(0, 8),
            spreadRadius: -3,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BookAppointment(doctor: doctor),
              ),
            );
            print('Button Pressed!');
          },
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.event_available_rounded,
                  color: PremiumColors.accent, size: 20),
              SizedBox(width: 10),
              Text(
                'Book Appointment',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<String> _safeCastToStringList(dynamic value) {
    if (value is List) {
      return value.map((e) => e.toString()).toList();
    }
    return [];
  }
}