

// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:vistacall/data/models/doctor.dart';

// class BookingSuccessPage extends StatefulWidget {
//   final DoctorModel doctor;
//   final DateTime selectedDate;
//   final String selectedSlot;
//   final String paymentMethod;

//   const BookingSuccessPage({
//     super.key,
//     required this.doctor,
//     required this.selectedDate,
//     required this.selectedSlot,
//     required this.paymentMethod,
//   });

//   @override
//   State<BookingSuccessPage> createState() => _BookingSuccessPageState();
// }

// class _BookingSuccessPageState extends State<BookingSuccessPage>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _scaleAnimation;
//   late Animation<double> _fadeAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       duration: const Duration(milliseconds: 800),
//       vsync: this,
//     );

//     _scaleAnimation = CurvedAnimation(
//       parent: _controller,
//       curve: Curves.elasticOut,
//     );

//     _fadeAnimation = CurvedAnimation(
//       parent: _controller,
//       curve: Curves.easeIn,
//     );

//     _controller.forward();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final colorScheme = theme.colorScheme;
//     final dateStr =
//         '${widget.selectedDate.year}-${widget.selectedDate.month.toString().padLeft(2, '0')}-${widget.selectedDate.day.toString().padLeft(2, '0')}';
//     final paymentStatus =
//         widget.paymentMethod == 'Pay Online' ? 'Completed' : 'Pending';

//     return Scaffold(
//       backgroundColor: colorScheme.background, // Dynamic background
//       body: SafeArea(
//         child: Column(
//           children: [
//             _buildHeader(theme, colorScheme),
//             Expanded(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.all(20),
//                 child: Column(
//                   children: [
//                     _buildSuccessIcon(colorScheme),
//                     const SizedBox(height: 32),
//                     _buildSuccessMessage(theme, colorScheme),
//                     const SizedBox(height: 24),
//                     _buildAppointmentCard(dateStr, theme, colorScheme),
//                     const SizedBox(height: 16),
//                     _buildDetailsCard(paymentStatus, theme, colorScheme),
//                     const SizedBox(height: 24),
//                     _buildActionButtons(context, theme, colorScheme),
//                     const SizedBox(height: 20),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildHeader(ThemeData theme, ColorScheme colorScheme) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//       decoration: BoxDecoration(
//         color: colorScheme.surface, // Dynamic surface
//         boxShadow: [
//           BoxShadow(
//             color: colorScheme.onSurface.withOpacity(0.05),
//             blurRadius: 10,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Container(
//             decoration: BoxDecoration(
//               color: colorScheme.surfaceVariant.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: IconButton(
//               onPressed: () => Navigator.pop(context),
//               icon: Icon(Icons.arrow_back_ios_rounded,
//                   size: 20, color: colorScheme.onSurfaceVariant),
//             ),
//           ),
//           const SizedBox(width: 12),
//           Text(
//             'Booking Confirmed',
//             style: theme.textTheme.titleLarge?.copyWith(
//               fontWeight: FontWeight.w700,
//               color: colorScheme.onSurface,
//               letterSpacing: 0.2,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildSuccessIcon(ColorScheme colorScheme) {
//     return ScaleTransition(
//       scale: _scaleAnimation,
//       child: Container(
//         width: 120,
//         height: 120,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [
//               colorScheme.secondary.withValues(alpha: 1.5),
//               colorScheme.secondaryContainer,
//             ],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//           shape: BoxShape.circle,
//           boxShadow: [
//             BoxShadow(
//               color: colorScheme.secondary.withOpacity(0.4),
//               blurRadius: 30,
//               offset: const Offset(0, 10),
//               spreadRadius: 0,
//             ),
//           ],
//         ),
//         child: Stack(
//           children: [
//             Positioned(
//               top: 20,
//               right: 20,
//               child: Container(
//                 width: 30,
//                 height: 30,
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [
//                       colorScheme.onSecondary.withOpacity(0.4),
//                       colorScheme.onSecondary.withOpacity(0.0),
//                     ],
//                   ),
//                   shape: BoxShape.circle,
//                 ),
//               ),
//             ),
//             Center(
//               child: Icon(
//                 Icons.check_rounded,
//                 color: colorScheme.onSecondary,
//                 size: 64,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildSuccessMessage(ThemeData theme, ColorScheme colorScheme) {
//     return FadeTransition(
//       opacity: _fadeAnimation,
//       child: Column(
//         children: [
//           Text(
//             'Booking Successful!',
//             style: theme.textTheme.headlineSmall?.copyWith(
//               fontWeight: FontWeight.w800,
//               color: colorScheme.onSurface,
//               letterSpacing: 0.3,
//             ),
//             textAlign: TextAlign.center,
//           ),
//           const SizedBox(height: 12),
//           Text(
//             'Your appointment has been confirmed',
//             style: theme.textTheme.bodyMedium?.copyWith(
//               fontWeight: FontWeight.w500,
//               color: colorScheme.onSurfaceVariant,
//               letterSpacing: 0.2,
//             ),
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildAppointmentCard(
//       String dateStr, ThemeData theme, ColorScheme colorScheme) {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [
//             colorScheme.secondary,
//             colorScheme.secondaryContainer.withValues(alpha: 0.85),
//           ],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: colorScheme.secondary.withValues(alpha: .2),
//             blurRadius: 20,
//             offset: const Offset(0, 8),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(12),
//                 decoration: BoxDecoration(
//                   color: colorScheme.onSecondary.withValues(alpha: 0.2),
//                   borderRadius: BorderRadius.circular(14),
//                 ),
//                 child: Icon(
//                   Icons.person_rounded,
//                   color: colorScheme.onSecondary,
//                   size: 28,
//                 ),
//               ),
//               const SizedBox(width: 16),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Dr. ${widget.doctor.personal['fullName']}',
//                       style: theme.textTheme.titleLarge?.copyWith(
//                         fontWeight: FontWeight.w700,
//                         color: colorScheme.onPrimary,
//                         letterSpacing: 0.2,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       widget.doctor.personal['department'] ?? 'General',
//                       style: theme.textTheme.bodyMedium?.copyWith(
//                         fontWeight: FontWeight.w500,
//                         color: colorScheme.onPrimary.withValues(alpha: .9),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 20),
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: colorScheme.onPrimary.withValues(alpha: 0.15),
//               borderRadius: BorderRadius.circular(14),
//               border: Border.all(
//                 color: colorScheme.onPrimary.withValues(alpha: .3),
//                 width: 1,
//               ),
//             ),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: _buildInfoItem(
//                     Icons.calendar_today_rounded,
//                     'Date',
//                     _formatDate(dateStr),
//                     theme,
//                     colorScheme,
//                   ),
//                 ),
//                 Container(
//                   width: 1,
//                   height: 40,
//                   color: colorScheme.onPrimary.withValues(alpha: 0.3),
//                 ),
//                 Expanded(
//                   child: _buildInfoItem(
//                     Icons.access_time_rounded,
//                     'Time',
//                     widget.selectedSlot,
//                     theme,
//                     colorScheme,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildInfoItem(IconData icon, String label, String value,
//       ThemeData theme, ColorScheme colorScheme) {
//     return Column(
//       children: [
//         Icon(icon, color: colorScheme.onPrimary, size: 20),
//         const SizedBox(height: 8),
//         Text(
//           label,
//           style: theme.textTheme.bodySmall?.copyWith(
//             fontWeight: FontWeight.w500,
//             color: colorScheme.onPrimary.withOpacity(0.8),
//           ),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           value,
//           style: theme.textTheme.bodyMedium?.copyWith(
//             fontWeight: FontWeight.w700,
//             color: colorScheme.onPrimary,
//           ),
//           textAlign: TextAlign.center,
//         ),
//       ],
//     );
//   }

//   Widget _buildDetailsCard(
//       String paymentStatus, ThemeData theme, ColorScheme colorScheme) {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: colorScheme.surface,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: colorScheme.onSurface.withOpacity(0.06),
//             blurRadius: 12,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'Booking Details',
//             style: theme.textTheme.titleMedium?.copyWith(
//               fontWeight: FontWeight.w700,
//               color: colorScheme.onSurface,
//             ),
//           ),
//           const SizedBox(height: 16),
//           _buildDetailRow(
//             Icons.payment_rounded,
//             'Payment Method',
//             widget.paymentMethod,
//             colorScheme.primary,
//             theme,
//             colorScheme,
//           ),
//           const SizedBox(height: 14),
//           _buildDetailRow(
//             Icons.account_balance_wallet_outlined,
//             'Payment Status',
//             paymentStatus,
//             paymentStatus == 'Completed'
//                 ? colorScheme.primary
//                 : colorScheme.error,
//             theme,
//             colorScheme,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildDetailRow(IconData icon, String label, String value, Color color,
//       ThemeData theme, ColorScheme colorScheme) {
//     return Row(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(10),
//           decoration: BoxDecoration(
//             color: color.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Icon(icon, color: color, size: 22),
//         ),
//         const SizedBox(width: 14),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 label,
//                 style: theme.textTheme.bodySmall?.copyWith(
//                   fontWeight: FontWeight.w500,
//                   color: colorScheme.onSurfaceVariant,
//                 ),
//               ),
//               const SizedBox(height: 2),
//               Text(
//                 value,
//                 style: theme.textTheme.bodyMedium?.copyWith(
//                   fontWeight: FontWeight.w600,
//                   color: colorScheme.onSurface,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildActionButtons(
//       BuildContext context, ThemeData theme, ColorScheme colorScheme) {
//     return Column(
//       children: [
//         Container(
//           width: double.infinity,
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 colorScheme.secondary,
//                 colorScheme.secondaryContainer.withValues(alpha: 1.0)
//               ],
//             ),
//             borderRadius: BorderRadius.circular(16),
//             boxShadow: [
//               BoxShadow(
//                 color: colorScheme.secondary.withValues(alpha: 0.2),
//                 blurRadius: 16,
//                 offset: const Offset(0, 6),
//               ),
//             ],
//           ),
//           child: Material(
//             color: Colors.transparent,
//             child: InkWell(
//               onTap: () => Navigator.pushNamedAndRemoveUntil(
//                   context, '/home', (route) => false),
//               borderRadius: BorderRadius.circular(16),
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 16),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(Icons.home_rounded,
//                         color: colorScheme.onPrimary, size: 22),
//                     const SizedBox(width: 10),
//                     Text(
//                       'Go to Home',
//                       style: theme.textTheme.titleMedium?.copyWith(
//                         fontWeight: FontWeight.w700,
//                         color: colorScheme.onPrimary,
//                         letterSpacing: 0.3,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//         const SizedBox(height: 12),
//         Container(
//           width: double.infinity,
//           decoration: BoxDecoration(
//             color: colorScheme.surface,
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(
//               color: colorScheme.primary.withValues(alpha: .3),
//               width: 1.5,
//             ),
//           ),
//           child: Material(
//             color: Colors.transparent,
//             child: InkWell(
//               onTap: () {
//                 Navigator.pushNamed(context, '/appointments');
//               },
//               borderRadius: BorderRadius.circular(16),
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 16),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(
//                       Icons.calendar_month_rounded,
//                       color: colorScheme.primary,
//                       size: 22,
//                     ),
//                     const SizedBox(width: 10),
//                     Text(
//                       'View Appointments',
//                       style: theme.textTheme.titleMedium?.copyWith(
//                         fontWeight: FontWeight.w700,
//                         color: colorScheme.primary,
//                         letterSpacing: 0.3,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   String _formatDate(String dateStr) {
//     try {
//       final date = DateTime.parse(dateStr);
//       return DateFormat('dd MMM yyyy').format(date);
//     } catch (_) {
//       return dateStr;
//     }
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:vistacall/data/models/doctor.dart';
import 'package:vistacall/utils/premium_theme.dart';

class BookingSuccessPage extends StatefulWidget {
  final DoctorModel doctor;
  final DateTime selectedDate;
  final String selectedSlot;
  final String paymentMethod;

  const BookingSuccessPage({
    super.key,
    required this.doctor,
    required this.selectedDate,
    required this.selectedSlot,
    required this.paymentMethod,
  });

  @override
  State<BookingSuccessPage> createState() => _BookingSuccessPageState();
}

class _BookingSuccessPageState extends State<BookingSuccessPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  static const Color _completed = Color(0xFF2E8B6E);
  static const Color _pending = Color(0xFF9C7F36);

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dateStr =
        '${widget.selectedDate.year}-${widget.selectedDate.month.toString().padLeft(2, '0')}-${widget.selectedDate.day.toString().padLeft(2, '0')}';
    final paymentStatus =
        widget.paymentMethod == 'Pay Online' ? 'Completed' : 'Pending';

    return Scaffold(
      backgroundColor: PremiumColors.surface,
      // No SafeArea: the navy header draws behind the status bar itself.
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
              child: Column(
                children: [
                  _buildSuccessIcon(),
                  const SizedBox(height: 28),
                  _buildSuccessMessage(),
                  const SizedBox(height: 26),
                  _buildAppointmentCard(dateStr),
                  const SizedBox(height: 16),
                  _buildDetailsCard(paymentStatus),
                  const SizedBox(height: 24),
                  _buildActionButtons(context),
                  SizedBox(height: 20 + MediaQuery.of(context).padding.bottom),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────────── Header ─────────────────────────────

  Widget _buildHeader(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          gradient: PremiumColors.headerGradient,
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(30),
          ),
          boxShadow: [
            BoxShadow(
              color: PremiumColors.navy900.withValues(alpha: 0.30),
              blurRadius: 24,
              offset: const Offset(0, 10),
              spreadRadius: -6,
            ),
          ],
        ),
        child: Stack(
          children: [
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
            Padding(
              padding: EdgeInsets.fromLTRB(16, top + 16, 20, 22),
              child: Row(
                children: [
                  Semantics(
                    button: true,
                    label: 'Back',
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.09),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                              color: Colors.white.withValues(alpha: 0.14)),
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Text(
                      'Booking Confirmed',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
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

  // ───────────────────────────── Success ─────────────────────────────

  Widget _buildSuccessIcon() {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Container(
        width: 144,
        height: 144,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: PremiumColors.accent.withValues(alpha: 0.12),
        ),
        child: Center(
          child: Container(
            width: 116,
            height: 116,
            decoration: BoxDecoration(
              gradient: PremiumColors.navyGradient,
              shape: BoxShape.circle,
              border: Border.all(color: PremiumColors.accent, width: 1.6),
              boxShadow: [
                BoxShadow(
                  color: PremiumColors.navy800.withValues(alpha: 0.35),
                  blurRadius: 30,
                  offset: const Offset(0, 12),
                  spreadRadius: -4,
                ),
              ],
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 20,
                  right: 22,
                  child: Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.white.withValues(alpha: 0.22),
                          Colors.white.withValues(alpha: 0.0),
                        ],
                      ),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                const Center(
                  child: Icon(
                    Icons.check_rounded,
                    color: PremiumColors.accent,
                    size: 62,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessMessage() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: const Column(
        children: [
          Text(
            'Booking Successful!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
              color: PremiumColors.ink,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'Your appointment has been confirmed',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w500,
              color: PremiumColors.muted,
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────────── Appointment ─────────────────────────────

  Widget _buildAppointmentCard(String dateStr) {
    final fullName = '${widget.doctor.personal['fullName']}';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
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
      child: Column(
        children: [
          Row(
            children: [
              PremiumAvatar(
                initials: premiumInitials(fullName),
                size: 58,
                ring: true,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dr. ${widget.doctor.personal['fullName']}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 18,
                        height: 1.2,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.1,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.doctor.personal['department'] ?? 'General',
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: PremiumColors.accent,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.14),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _buildInfoItem(
                    Icons.calendar_today_rounded,
                    'Date',
                    _formatDate(dateStr),
                  ),
                ),
                Container(
                  width: 1,
                  height: 44,
                  color: PremiumColors.accent.withValues(alpha: 0.4),
                ),
                Expanded(
                  child: _buildInfoItem(
                    Icons.access_time_rounded,
                    'Time',
                    widget.selectedSlot,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: PremiumColors.accent, size: 20),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.white.withValues(alpha: 0.65),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  // ───────────────────────────── Details ─────────────────────────────

  Widget _buildDetailsCard(String paymentStatus) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: PremiumColors.line),
        boxShadow: PremiumColors.softShadow(0.07),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Booking Details',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.2,
              color: PremiumColors.ink,
            ),
          ),
          const SizedBox(height: 16),
          _buildDetailRow(
            Icons.payment_rounded,
            'Payment Method',
            widget.paymentMethod,
            PremiumColors.navy700,
          ),
          const SizedBox(height: 14),
          Container(height: 1, color: PremiumColors.line),
          const SizedBox(height: 14),
          _buildDetailRow(
            Icons.account_balance_wallet_outlined,
            'Payment Status',
            paymentStatus,
            paymentStatus == 'Completed' ? _completed : _pending,
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(
      IconData icon, String label, String value, Color color) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: color, size: 22),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                  color: PremiumColors.muted,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: value == 'Completed' || value == 'Pending'
                      ? color
                      : PremiumColors.ink,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ───────────────────────────── Actions ─────────────────────────────

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: PremiumColors.navyGradient,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: PremiumColors.accent.withValues(alpha: 0.35),
              width: 0.8,
            ),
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
              onTap: () => Navigator.pushNamedAndRemoveUntil(
                  context, '/home', (route) => false),
              borderRadius: BorderRadius.circular(18),
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 17),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.home_rounded,
                        color: PremiumColors.accent, size: 22),
                    SizedBox(width: 10),
                    Text(
                      'Go to Home',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: PremiumColors.navy700.withValues(alpha: 0.35),
              width: 1.4,
            ),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/appointments');
              },
              borderRadius: BorderRadius.circular(18),
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 17),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.calendar_month_rounded,
                      color: PremiumColors.navy700,
                      size: 22,
                    ),
                    SizedBox(width: 10),
                    Text(
                      'View Appointments',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3,
                        color: PremiumColors.navy700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('dd MMM yyyy').format(date);
    } catch (_) {
      return dateStr;
    }
  }
}