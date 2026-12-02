// import 'package:flutter/material.dart';
// import 'package:vistacall/data/models/doctor.dart';
// import 'package:vistacall/viewmodels/favorite_viewmodel.dart';

// class DrProfileAppBar extends StatelessWidget implements PreferredSizeWidget {
//   final DoctorModel doctor;
//   final FavoriteViewModel favoriteViewModel;

//   const DrProfileAppBar({
//     super.key,
//     required this.doctor,
//     required this.favoriteViewModel,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final colorScheme = theme.colorScheme;

//     return AppBar(
//       backgroundColor: colorScheme.background,
//       elevation: 0,
//       title: Row(
//         children: [
//           Expanded(
//             child: Text(
//               'Dr.${doctor.personal['fullName'] as String? ?? 'Unknown'}',
//               style: theme.textTheme.titleLarge?.copyWith(
//                 fontWeight: FontWeight.bold,
//                 color: colorScheme.onBackground,
//               ),
//             ),
//           ),
//           const SizedBox(width: 130),
//           IconButton(
//             onPressed: favoriteViewModel.error == null
//                 ? () => favoriteViewModel.toggleFavorite(doctor, doctorId: doctor.id)
//                 : null,
//             icon: Icon(
//               favoriteViewModel.isFavorite ? Icons.favorite : Icons.favorite_border,
//               color: favoriteViewModel.isFavorite
//                   ? colorScheme.error
//                   : colorScheme.onBackground,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Size get preferredSize => const Size.fromHeight(kToolbarHeight);
// }



import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vistacall/data/models/doctor.dart';
import 'package:vistacall/utils/premium_theme.dart';
import 'package:vistacall/viewmodels/favorite_viewmodel.dart';

class DrProfileAppBar extends StatelessWidget implements PreferredSizeWidget {
  final DoctorModel doctor;
  final FavoriteViewModel favoriteViewModel;

  const DrProfileAppBar({
    super.key,
    required this.doctor,
    required this.favoriteViewModel,
  });

  static const double _toolbarHeight = 76;
  static const BorderRadius _radius = BorderRadius.only(
    bottomLeft: Radius.circular(30),
    bottomRight: Radius.circular(30),
  );
  static const Color _favoriteColor = Color(0xFFFF7A8A);

  @override
  Widget build(BuildContext context) {
    final canToggle = favoriteViewModel.error == null;

    return Container(
      decoration: BoxDecoration(
        borderRadius: _radius,
        boxShadow: [
          BoxShadow(
            color: PremiumColors.navy900.withValues(alpha: 0.30),
            blurRadius: 24,
            offset: const Offset(0, 10),
            spreadRadius: -6,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: _radius,
        child: Stack(
          children: [
            const Positioned.fill(
              child: DecoratedBox(
                decoration:
                    BoxDecoration(gradient: PremiumColors.headerGradient),
              ),
            ),
            Positioned(
              top: -40,
              right: -24,
              child: _circle(140, Colors.white.withValues(alpha: 0.05)),
            ),
            Positioned(
              bottom: -52,
              left: -20,
              child: _circle(110, PremiumColors.accent.withValues(alpha: 0.08)),
            ),
            AppBar(
              backgroundColor: Colors.transparent,
              foregroundColor: Colors.white,
              elevation: 0,
              scrolledUnderElevation: 0,
              surfaceTintColor: Colors.transparent,
              toolbarHeight: _toolbarHeight,
              systemOverlayStyle: SystemUiOverlayStyle.light,
              automaticallyImplyLeading: false,
              leadingWidth: 68,
              titleSpacing: 6,
              leading: Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Center(
                  child: _glassButton(
                    onTap: () => Navigator.maybePop(context),
                    child: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Colors.white,
                      size: 17,
                    ),
                    label: 'Back',
                  ),
                ),
              ),
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Dr.${doctor.personal['fullName'] as String? ?? 'Unknown'}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.2,
                      height: 1.15,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'DOCTOR PROFILE',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.6),
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.4,
                    ),
                  ),
                ],
              ),
              actions: [
                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Center(
                    child: Opacity(
                      opacity: canToggle ? 1 : 0.5,
                      child: _glassButton(
                        onTap: canToggle
                            ? () => favoriteViewModel.toggleFavorite(doctor,
                                doctorId: doctor.id)
                            : null,
                        label: 'Favorite',
                        child: Icon(
                          favoriteViewModel.isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          color: favoriteViewModel.isFavorite
                              ? _favoriteColor
                              : Colors.white,
                          size: 21,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _glassButton({
    required Widget child,
    required String label,
    VoidCallback? onTap,
  }) {
    return Semantics(
      button: true,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.09),
            borderRadius: BorderRadius.circular(13),
            border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _circle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(_toolbarHeight);
}