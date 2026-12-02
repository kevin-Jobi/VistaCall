// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_rating_bar/flutter_rating_bar.dart';
// import 'package:intl/intl.dart';
// import 'package:vistacall/data/models/doctor.dart';
// import 'package:vistacall/presentation/widgets/drprofile/review_card.dart';
// import 'package:vistacall/theme/app_theme.dart';

// class DrProfileReviewsSection extends StatelessWidget {
//   final DoctorModel doctor;

//   const DrProfileReviewsSection({super.key, required this.doctor});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final colorScheme = theme.colorScheme;

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               'Patient Reviews',
//               style: theme.textTheme.titleMedium?.copyWith(
//                 fontWeight: FontWeight.bold,
//                 color: colorScheme.onSurface,
//               ),
//             ),
//             Text(
//               '${doctor.numRatings} reviews',
//               style: theme.textTheme.bodySmall?.copyWith(
//                 fontWeight: FontWeight.w500,
//                 color: colorScheme.onSurfaceVariant,
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 16),
//         Container(
//           padding: const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             color: colorScheme.surface,
//             borderRadius: BorderRadius.circular(20),
//             boxShadow: [
//               BoxShadow(
//                 color: colorScheme.onSurface.withValues(alpha: 0.06),
//                 blurRadius: 12,
//                 offset: const Offset(0, 4),
//               ),
//             ],
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   RatingBarIndicator(
//                     rating: doctor.averageRating,
//                     itemBuilder: (context, _) => Icon(
//                       Icons.star,
//                       color: AppTheme.accentColorLight.withValues(alpha: .9),
//                     ),
//                     itemCount: 5,
//                     itemSize: 20.0,
//                     direction: Axis.horizontal,
//                   ),
//                   const SizedBox(width: 12),
//                   Text(
//                     doctor.averageRating.toStringAsFixed(1),
//                     style: theme.textTheme.titleMedium?.copyWith(
//                       fontWeight: FontWeight.w600,
//                       color: colorScheme.onSurface,
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),
//               StreamBuilder(
//                 stream: FirebaseFirestore.instance
//                     .collection('doctors')
//                     .doc(doctor.id)
//                     .collection('reviews')
//                     .orderBy('timestamp', descending: true)
//                     .limit(5)
//                     .snapshots(),
//                 builder: (context, snapshot) {
//                   if (snapshot.connectionState == ConnectionState.waiting) {
//                     return Center(
//                       child: Padding(
//                         padding: const EdgeInsets.all(20),
//                         child: CircularProgressIndicator(
//                           color: colorScheme.primary,
//                         ),
//                       ),
//                     );
//                   }

//                   if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//                     return Center(
//                       child: Padding(
//                         padding: const EdgeInsets.all(20.0),
//                         child: Text(
//                           'No reviews yet',
//                           style: theme.textTheme.bodyMedium?.copyWith(
//                             color: colorScheme.onSurfaceVariant,
//                           ),
//                         ),
//                       ),
//                     );
//                   }

//                   final reviews = snapshot.data!.docs;
//                   return Column(
//                     children: reviews.map((doc) {
//                       final data = doc.data() as Map<String, dynamic>;
//                       final rating = (data['rating'] as num?)?.toDouble() ?? 0.0;
//                       final reviewText = data['review'] ?? '';
//                       final timestamp = (data['timestamp'] as Timestamp?)?.toDate();
//                       final formattedDate = timestamp != null
//                           ? DateFormat('MMM dd, yyyy').format(timestamp)
//                           : 'Unknown date';

//                       return Padding(
//                         padding: const EdgeInsets.only(bottom: 16.0),
//                         child: ReviewCard(
//                           rating: rating,
//                           reviewText: reviewText,
//                           date: formattedDate,
//                         ),
//                       );
//                     }).toList(),
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }





import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:intl/intl.dart';
import 'package:vistacall/data/models/doctor.dart';
import 'package:vistacall/presentation/widgets/drprofile/review_card.dart';
import 'package:vistacall/utils/premium_theme.dart';

class DrProfileReviewsSection extends StatelessWidget {
  final DoctorModel doctor;

  const DrProfileReviewsSection({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Patient Reviews',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.2,
                color: PremiumColors.ink,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: PremiumColors.navy800.withValues(alpha: 0.07),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '${doctor.numRatings} reviews',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: PremiumColors.navy700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Container(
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
                children: [
                  Text(
                    doctor.averageRating.toStringAsFixed(1),
                    style: const TextStyle(
                      fontSize: 30,
                      height: 1,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                      color: PremiumColors.navy800,
                    ),
                  ),
                  const SizedBox(width: 12),
                  RatingBarIndicator(
                    rating: doctor.averageRating,
                    itemBuilder: (context, _) => const Icon(
                      Icons.star_rounded,
                      color: PremiumColors.accent,
                    ),
                    itemCount: 5,
                    itemSize: 22.0,
                    direction: Axis.horizontal,
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Container(height: 1, color: PremiumColors.line),
              const SizedBox(height: 18),
              StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection('doctors')
                    .doc(doctor.id)
                    .collection('reviews')
                    .orderBy('timestamp', descending: true)
                    .limit(5)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: CircularProgressIndicator(
                          color: PremiumColors.navy600,
                          strokeWidth: 3,
                        ),
                      ),
                    );
                  }

                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            Container(
                              width: 54,
                              height: 54,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: PremiumColors.navy800
                                    .withValues(alpha: 0.07),
                              ),
                              child: const Icon(
                                Icons.rate_review_outlined,
                                color: PremiumColors.navy700,
                                size: 24,
                              ),
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'No reviews yet',
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w500,
                                color: PremiumColors.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  final reviews = snapshot.data!.docs;
                  return Column(
                    children: reviews.map((doc) {
                      final data = doc.data() as Map<String, dynamic>;
                      final rating = (data['rating'] as num?)?.toDouble() ?? 0.0;
                      final reviewText = data['review'] ?? '';
                      final timestamp =
                          (data['timestamp'] as Timestamp?)?.toDate();
                      final formattedDate = timestamp != null
                          ? DateFormat('MMM dd, yyyy').format(timestamp)
                          : 'Unknown date';

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: ReviewCard(
                          rating: rating,
                          reviewText: reviewText,
                          date: formattedDate,
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}