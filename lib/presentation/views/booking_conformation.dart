// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:provider/provider.dart';
// import 'package:vistacall/presentation/widgets/booking_confirmation/bill_details.dart';
// import 'package:vistacall/presentation/widgets/booking_confirmation/confirm_button.dart';
// import 'package:vistacall/presentation/widgets/booking_confirmation/patient_section.dart';
// import 'package:vistacall/presentation/widgets/booking_confirmation/vista_promise.dart';
// import '../../bloc/add_patient/patient_bloc.dart';
// import '../../bloc/payment/payment_bloc.dart';
// import '../../viewmodels/booking_confirmation_viewmodel.dart';
// import '../widgets/booking_confirmation/doctor_card.dart';
// import '../widgets/booking_confirmation/appointment_card.dart';
// import '../widgets/booking_confirmation/payment_section.dart';

// import '../../data/models/doctor.dart';
// import '../../presentation/views/booking_successpage.dart';

// class BookingConformation extends StatefulWidget {
//   final DoctorModel doctor;
//   final DateTime? selectedDate;
//   final String? selectedSlot;

//   const BookingConformation({
//     super.key,
//     required this.doctor,
//     this.selectedDate,
//     this.selectedSlot,
//   });

//   @override
//   State<BookingConformation> createState() => _BookingConfirmationPageState();
// }

// class _BookingConfirmationPageState extends State<BookingConformation> {
//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (context) => BookingConfirmationViewModel(
//         doctor: widget.doctor,
//         selectedDate: widget.selectedDate,
//         selectedSlot: widget.selectedSlot,
//       ),
//       child: Consumer<BookingConfirmationViewModel>(
//         builder: (context, viewModel, child) {
//           final theme = Theme.of(context);
//           final colorScheme = theme.colorScheme;

//           return MultiBlocProvider(
//             providers: [
//               BlocProvider(create: (context) => PaymentBloc()),
//               BlocProvider(
//                   create: (context) => PatientBloc()..add(LoadPatients())),
//             ],
//             child: BlocListener<PaymentBloc, PaymentState>(
//               listener: (context, state) =>
//                   _handlePaymentState(context, state, colorScheme),
//               child: Scaffold(
//                 backgroundColor: colorScheme.background,
//                 appBar: _buildAppBar(context, colorScheme),
//                 body: SafeArea(
//                   child: SingleChildScrollView(
//                     physics: const BouncingScrollPhysics(),
//                     child: Column(
//                       children: [
//                         const SizedBox(height: 20),
//                         DoctorCard(
//                             viewModel: viewModel,
//                             theme: theme,
//                             colorScheme: colorScheme),
//                         const SizedBox(height: 20),
//                         AppointmentCard(
//                             viewModel: viewModel,
//                             theme: theme,
//                             colorScheme: colorScheme),
//                         const SizedBox(height: 20),
//                         VistaPromise(theme: theme, colorScheme: colorScheme),
//                         const SizedBox(height: 30),
//                         PaymentSection(
//                             viewModel: viewModel,
//                             theme: theme,
//                             colorScheme: colorScheme),
//                         const SizedBox(height: 30),
//                         BillDetails(
//                             viewModel: viewModel,
//                             theme: theme,
//                             colorScheme: colorScheme),
//                         const SizedBox(height: 30),
//                         PatientSection(
//                             viewModel: viewModel,
//                             theme: theme,
//                             colorScheme: colorScheme),
//                         const SizedBox(height: 30),
//                         ConfirmButton(
//                             viewModel: viewModel,
//                             theme: theme,
//                             colorScheme: colorScheme),
//                         const SizedBox(height: 30),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   PreferredSizeWidget _buildAppBar(
//       BuildContext context, ColorScheme colorScheme) {
//     return AppBar(
//       backgroundColor: colorScheme.surface,
//       elevation: 0,
//       leading: IconButton(
//         onPressed: () => Navigator.of(context).pop(),
//         icon: Container(
//           padding: const EdgeInsets.all(8),
//           decoration: BoxDecoration(
//             color: colorScheme.surfaceVariant.withValues(alpha: .1),
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Icon(Icons.arrow_back_ios_new,
//               size: 18, color: colorScheme.onSurface),
//         ),
//       ),
//       title: Row(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                   colors: [colorScheme.primary, colorScheme.primaryContainer]),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Icon(Icons.local_hospital_rounded,
//                 color: colorScheme.onPrimary, size: 20),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Text(
//               'Booking Confirmation',
//               style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//                     fontWeight: FontWeight.w600,
//                     color: colorScheme.onSurface,
//                   ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   void _handlePaymentState(
//       BuildContext context, PaymentState state, ColorScheme colorScheme) {
//     if (state is PaymentSuccess) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//             content: Text('Booking confirmed!',
//                 style: TextStyle(color: colorScheme.onInverseSurface)),
//             backgroundColor: colorScheme.inverseSurface),
//       );
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (context) => BookingSuccessPage(
//             doctor: state.doctor!,
//             selectedDate: state.selectedDate!,
//             selectedSlot: state.selectedSlot!,
//             paymentMethod: state.paymentMethod!,
//           ),
//         ),
//       );
//     } else if (state is PaymentError) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//             content: Text(state.error,
//                 style: TextStyle(color: colorScheme.onErrorContainer)),
//             backgroundColor: colorScheme.errorContainer),
//       );
//     }
//   }
// }



import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:vistacall/bloc/appointments/appointments_bloc.dart';
import 'package:vistacall/bloc/appointments/appointments_event.dart';
import 'package:vistacall/presentation/widgets/booking_confirmation/bill_details.dart';
import 'package:vistacall/presentation/widgets/booking_confirmation/confirm_button.dart';
import 'package:vistacall/presentation/widgets/booking_confirmation/patient_section.dart';
import 'package:vistacall/presentation/widgets/booking_confirmation/vista_promise.dart';
import 'package:vistacall/utils/premium_theme.dart';
import '../../bloc/add_patient/patient_bloc.dart';
import '../../bloc/payment/payment_bloc.dart';
import '../../viewmodels/booking_confirmation_viewmodel.dart';
import '../widgets/booking_confirmation/doctor_card.dart';
import '../widgets/booking_confirmation/appointment_card.dart';
import '../widgets/booking_confirmation/payment_section.dart';

import '../../data/models/doctor.dart';
import '../../presentation/views/booking_successpage.dart';

class BookingConformation extends StatefulWidget {
  final DoctorModel doctor;
  final DateTime? selectedDate;
  final String? selectedSlot;

  const BookingConformation({
    super.key,
    required this.doctor,
    this.selectedDate,
    this.selectedSlot,
  });

  @override
  State<BookingConformation> createState() => _BookingConfirmationPageState();
}

class _BookingConfirmationPageState extends State<BookingConformation> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => BookingConfirmationViewModel(
        doctor: widget.doctor,
        selectedDate: widget.selectedDate,
        selectedSlot: widget.selectedSlot,
      ),
      child: Consumer<BookingConfirmationViewModel>(
        builder: (context, viewModel, child) {
          final theme = Theme.of(context);
          final colorScheme = theme.colorScheme;

          return MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => PaymentBloc()),
              BlocProvider(
                  create: (context) => PatientBloc()..add(LoadPatients())),
            ],
            child: BlocListener<PaymentBloc, PaymentState>(
              listener: (context, state) =>
                  _handlePaymentState(context, state, colorScheme),
              child: Scaffold(
                backgroundColor: PremiumColors.surface,
                appBar: _buildAppBar(context, colorScheme),
                body: SafeArea(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        const SizedBox(height: 22),
                        DoctorCard(
                            viewModel: viewModel,
                            theme: theme,
                            colorScheme: colorScheme),
                        const SizedBox(height: 20),
                        AppointmentCard(
                            viewModel: viewModel,
                            theme: theme,
                            colorScheme: colorScheme),
                        const SizedBox(height: 20),
                        VistaPromise(theme: theme, colorScheme: colorScheme),
                        const SizedBox(height: 28),
                        PaymentSection(
                            viewModel: viewModel,
                            theme: theme,
                            colorScheme: colorScheme),
                        const SizedBox(height: 28),
                        BillDetails(
                            viewModel: viewModel,
                            theme: theme,
                            colorScheme: colorScheme),
                        const SizedBox(height: 28),
                        PatientSection(
                            viewModel: viewModel,
                            theme: theme,
                            colorScheme: colorScheme),
                        const SizedBox(height: 28),
                        ConfirmButton(
                            viewModel: viewModel,
                            theme: theme,
                            colorScheme: colorScheme),
                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
      BuildContext context, ColorScheme colorScheme) {
    return const _ConfirmationAppBar();
  }

  void _handlePaymentState(
      BuildContext context, PaymentState state, ColorScheme colorScheme) {
    if (state is PaymentSuccess) {
      context.read<AppointmentsBloc>().add(LoadAppointmentsEvent());
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'Booking confirmed!',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
          ),
          backgroundColor: PremiumColors.navy800,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          margin: const EdgeInsets.all(16),
        ),
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => BookingSuccessPage(
            doctor: state.doctor!,
            selectedDate: state.selectedDate!,
            selectedSlot: state.selectedSlot!,
            paymentMethod: state.paymentMethod!,
          ),
        ),
      );
    } else if (state is PaymentError) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            state.error,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.w500),
          ),
          backgroundColor: PremiumColors.danger,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          margin: const EdgeInsets.all(16),
        ),
      );
    }
  }
}

class _ConfirmationAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const _ConfirmationAppBar();

  static const double _toolbarHeight = 76;
  static const BorderRadius _radius = BorderRadius.only(
    bottomLeft: Radius.circular(30),
    bottomRight: Radius.circular(30),
  );

  @override
  Widget build(BuildContext context) {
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
                  child: Semantics(
                    button: true,
                    label: 'Back',
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.09),
                          borderRadius: BorderRadius.circular(13),
                          border: Border.all(
                              color: Colors.white.withValues(alpha: 0.14)),
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: Colors.white,
                          size: 17,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              title: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: PremiumColors.accent.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: PremiumColors.accent.withValues(alpha: 0.55),
                      ),
                    ),
                    child: const Icon(
                      Icons.local_hospital_rounded,
                      color: PremiumColors.accent,
                      size: 19,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Booking Confirmation',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2,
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

  @override
  Size get preferredSize => const Size.fromHeight(_toolbarHeight);
}
