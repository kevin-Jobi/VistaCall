import 'package:flutter/material.dart';
import 'package:vistacall/data/models/doctor.dart';
import 'package:vistacall/utils/premium_theme.dart';

class TopDoctorsList extends StatelessWidget {
  final List<DoctorModel> doctors;
  final ValueChanged<DoctorModel>? onDoctorTap;

  const TopDoctorsList({
    super.key,
    required this.doctors,
    this.onDoctorTap,
  });

  static const int _maxDoctors = 5;
  static const double _priorReviewCount = 5;

  List<_RankedDoctor> get _topDoctors {
    final reviewedDoctors = doctors.where((doctor) {
      return doctor.numRatings > 0 &&
          doctor.averageRating.isFinite &&
          doctor.averageRating >= 1 &&
          doctor.averageRating <= 5;
    }).toList();

    if (reviewedDoctors.isEmpty) return const [];

    final totalRatings = reviewedDoctors.fold<int>(
      0,
      (total, doctor) => total + doctor.numRatings,
    );
    final weightedAverage = reviewedDoctors.fold<double>(
          0,
          (total, doctor) =>
              total + doctor.averageRating * doctor.numRatings,
        ) /
        totalRatings;

    final ranked = reviewedDoctors.map((doctor) {
      final reviewCount = doctor.numRatings.toDouble();
      final score = (reviewCount / (reviewCount + _priorReviewCount)) *
              doctor.averageRating +
          (_priorReviewCount / (reviewCount + _priorReviewCount)) *
              weightedAverage;
      return _RankedDoctor(doctor: doctor, score: score);
    }).toList();

    ranked.sort((a, b) {
      final scoreOrder = b.score.compareTo(a.score);
      if (scoreOrder != 0) return scoreOrder;

      final ratingOrder =
          b.doctor.averageRating.compareTo(a.doctor.averageRating);
      if (ratingOrder != 0) return ratingOrder;

      final reviewCountOrder =
          b.doctor.numRatings.compareTo(a.doctor.numRatings);
      if (reviewCountOrder != 0) return reviewCountOrder;

      final aName = a.doctor.personal['fullName']?.toString() ?? '';
      final bName = b.doctor.personal['fullName']?.toString() ?? '';
      return aName.toLowerCase().compareTo(bName.toLowerCase());
    });

    return ranked.take(_maxDoctors).toList();
  }

  @override
  Widget build(BuildContext context) {
    final topDoctors = _topDoctors;
    if (topDoctors.isEmpty) {
      return const SizedBox(
        height: 120,
        child: Center(
          child: Text(
            'No doctor reviews yet.',
            style: TextStyle(color: PremiumColors.muted),
          ),
        ),
      );
    }

    return SizedBox(
      height: 230,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: topDoctors.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (context, index) {
          final doctor = topDoctors[index].doctor;
          final name = doctor.personal['fullName']?.toString().trim();
          final department = doctor.personal['department']?.toString().trim();
          final photoUrl = doctor.personal['profileImageUrl']?.toString();
          final fee = doctor.availability['fees']?.toString().trim();

          return GestureDetector(
            onTap: onDoctorTap == null ? null : () => onDoctorTap!(doctor),
            child: Container(
              width: 176,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: PremiumColors.line),
                boxShadow: PremiumColors.softShadow(),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      PremiumAvatar(
                        initials: premiumInitials(
                          name == null || name.isEmpty ? 'Doctor' : name,
                        ),
                        size: 48,
                        imageUrl: photoUrl,
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: PremiumColors.accent.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              size: 14,
                              color: PremiumColors.accent,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              doctor.averageRating.toStringAsFixed(1),
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: PremiumColors.ink,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    name == null || name.isEmpty ? 'Doctor' : name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      color: PremiumColors.ink,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    department == null || department.isEmpty
                        ? 'Specialist'
                        : department,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: PremiumColors.muted,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${doctor.numRatings} '
                    '${doctor.numRatings == 1 ? 'review' : 'reviews'}',
                    style: const TextStyle(
                      fontSize: 11,
                      color: PremiumColors.muted,
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      // Expanded(
                      //   child: Text.rich(
                      //     TextSpan(
                      //       children: [
                      //         TextSpan(
                      //           text: fee == null || fee.isEmpty
                      //               ? 'Fee N/A'
                      //               : '₹$fee',
                      //           style: const TextStyle(
                      //             fontSize: 15,
                      //             fontWeight: FontWeight.w700,
                      //             color: PremiumColors.navy800,
                      //           ),
                      //         ),
                      //         if (fee != null && fee.isNotEmpty)
                      //           const TextSpan(
                      //             text: ' /visit',
                      //             style: TextStyle(
                      //               fontSize: 11,
                      //               color: PremiumColors.muted,
                      //             ),
                      //           ),
                      //       ],
                      //     ),
                      //     maxLines: 1,
                      //     overflow: TextOverflow.ellipsis,
                      //   ),
                      // ),
                      const SizedBox(width: 4),
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          gradient: PremiumColors.navyGradient,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.arrow_outward_rounded,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _RankedDoctor {
  final DoctorModel doctor;
  final double score;

  const _RankedDoctor({required this.doctor, required this.score});
}
