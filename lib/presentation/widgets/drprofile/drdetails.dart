// import 'package:flutter/material.dart';
// import 'package:flutter_rating_bar/flutter_rating_bar.dart';
// import 'package:vistacall/theme/app_theme.dart'; 

// class Drdetails extends StatelessWidget {
//   final dynamic doctor; // DoctorModel
//   const Drdetails({super.key, required this.doctor});

//   @override
//   Widget build(BuildContext context) {
//     // Safely access averageRating and numRatings
//     final double averageRating = doctor.averageRating?.toDouble() ?? 0.0;
//     final int numRatings = doctor.numRatings ?? 0;

//     return Column(
//       children: [
//         GridView.count(
//           crossAxisCount: 3,
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           children: [
//             const GridItem(
//               title: 'Hospital',
//               icon: Icon(Icons.local_hospital),
//               subtitle: 'Work',
//             ),
//             GridItem(
//               title: '${doctor.availability['yearsOfExperience'] ?? 0} Years',
//               icon: const Icon(Icons.medical_information),
//               subtitle: 'Experience',
//             ),
//             GridItem(
//               title: averageRating == 0.0
//                   ? 'No Ratings'
//                   : '${averageRating.toStringAsFixed(1)} ($numRatings)',
//               icon: RatingBarIndicator(
//                 rating: averageRating,
//                 itemBuilder: (context, _) =>  Icon(
//                   Icons.star,
//                   color: AppTheme.accentColorLight.withValues(alpha: .9),
//                 ),
//                 itemCount: 5,
//                 itemSize: 20.0,
//                 direction: Axis.horizontal,
//               ),
//               subtitle: 'Rating',
//             ),
//           ],
//         )
//       ],
//     );
//   }
// }

// class GridItem extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   final Widget icon; 
//   const GridItem({
//     super.key,
//     required this.title,
//     required this.icon,
//     required this.subtitle,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         CircleAvatar(
//           backgroundColor: const Color.fromARGB(255, 111, 190, 243),
//           radius: 30,
//           child: icon,
//         ),
//         const SizedBox(height: 5),
//         Text(
//           title,
//           textAlign: TextAlign.center,
//           style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
//         ),
//         Text(subtitle),
//       ],
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:vistacall/utils/premium_theme.dart';

class Drdetails extends StatelessWidget {
  final dynamic doctor; // DoctorModel
  const Drdetails({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    // Safely access averageRating and numRatings
    final double averageRating = doctor.averageRating?.toDouble() ?? 0.0;
    final int numRatings = doctor.numRatings ?? 0;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Expanded(
            child: GridItem(
              title: 'Hospital',
              icon: Icon(Icons.local_hospital_outlined,
                  color: PremiumColors.navy700, size: 22),
              subtitle: 'Work',
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: GridItem(
              title: '${doctor.availability['yearsOfExperience'] ?? 0} Years',
              icon: const Icon(Icons.medical_information_outlined,
                  color: PremiumColors.navy700, size: 22),
              subtitle: 'Experience',
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: GridItem(
              title: averageRating == 0.0
                  ? 'No Ratings'
                  : '${averageRating.toStringAsFixed(1)} ($numRatings)',
              icon: const Icon(Icons.star_rounded,
                  color: PremiumColors.accent, size: 24),
              subtitle: 'Rating',
            ),
          ),
        ],
      ),
    );
  }
}

class GridItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget icon;
  const GridItem({
    super.key,
    required this.title,
    required this.icon,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: PremiumColors.line),
        boxShadow: PremiumColors.softShadow(0.06),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: PremiumColors.navy800.withValues(alpha: 0.07),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(child: icon),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 14.5,
              height: 1.2,
              fontWeight: FontWeight.w800,
              color: PremiumColors.ink,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: PremiumColors.muted,
            ),
          ),
        ],
      ),
    );
  }
}