// import 'package:flutter/material.dart';

// class DrCard extends StatelessWidget {
//   final dynamic doctor;
//   const DrCard({super.key, required this.doctor});

//   @override
//   Widget build(BuildContext context) {
//     final imageUrl = doctor.personal?['profileImageUrl']?.toString(); //

//     return Card(
//         elevation: 2,
//         margin: const EdgeInsets.only(bottom: 16),
//         child: ListTile(
//           leading: CircleAvatar(
//               backgroundColor: Colors.grey,
//               backgroundImage: imageUrl != null ? NetworkImage(imageUrl) : null,
//               child: imageUrl == null
//                   ? const Icon(
//                       Icons.person,
//                       color: Colors.white,
//                     )
//                   : null),
//           title: Text(
//             'Dr.${doctor.personal['fullName'] as String}',
//             style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//           ),
//           subtitle: RichText(
//               text: TextSpan(
//                   style: const TextStyle(color: Colors.black, fontSize: 16),
//                   children: [
//                 TextSpan(
//                     text: '${doctor.personal['department']} \n',
//                     style: const TextStyle(color: Colors.green)),
//                 TextSpan(
//                   text: '${doctor.personal['hospitalName']}',
//                 ),
//               ])),
//         ));
//   }
// }


import 'package:flutter/material.dart';
import 'package:vistacall/utils/premium_theme.dart';

class DrCard extends StatelessWidget {
  final dynamic doctor;
  const DrCard({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    final imageUrl = doctor.personal?['profileImageUrl']?.toString(); //
    final fullName = doctor.personal['fullName'] as String;
    final department = doctor.personal['department']?.toString() ?? '';
    final hospital = doctor.personal['hospitalName']?.toString() ?? '';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: PremiumColors.navyGradient,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: PremiumColors.accent.withValues(alpha: 0.35),
          width: 0.8,
        ),
        boxShadow: [
          BoxShadow(
            color: PremiumColors.navy800.withValues(alpha: 0.28),
            blurRadius: 30,
            offset: const Offset(0, 14),
            spreadRadius: -4,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.10),
              border: Border.all(color: PremiumColors.accent, width: 1.5),
            ),
            child: ClipOval(
              child: imageUrl != null
                  ? Image.network(
                      imageUrl,
                      width: 72,
                      height: 72,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _initials(fullName),
                    )
                  : _initials(fullName),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dr.$fullName',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    height: 1.2,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.2,
                  ),
                ),
                if (department.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: PremiumColors.accent.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color: PremiumColors.accent.withValues(alpha: 0.4)),
                    ),
                    child: Text(
                      department,
                      style: const TextStyle(
                        color: PremiumColors.accent,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                ],
                if (hospital.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.local_hospital_outlined,
                          size: 15, color: Colors.white.withValues(alpha: 0.65)),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          hospital,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.75),
                            fontSize: 13,
                            height: 1.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _initials(String name) {
    return Center(
      child: Text(
        premiumInitials(name),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}