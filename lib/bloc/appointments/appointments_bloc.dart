import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vistacall/bloc/appointments/appointments_event.dart';
import 'package:vistacall/bloc/appointments/appointments_state.dart';
import 'package:vistacall/data/models/appointment.dart';

class AppointmentsBloc extends Bloc<AppointmentsEvent, AppointmentsState> {
  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>?
      _bookingsSubscription;
  String? _subscribedUserId;
  int _subscriptionGeneration = 0;
  int _latestSnapshotVersion = 0;

  AppointmentsBloc() : super(AppointmentsLoadingState()) {
    on<LoadAppointmentsEvent>(_onLoadAppointments);
    on<ToggleAppointmentsEvent>(_onToggleAppointments);
    on<_BookingsSnapshotReceived>(_onBookingsSnapshotReceived);
    on<_BookingsStreamFailed>(_onBookingsStreamFailed);
  }

  Future<void> _onLoadAppointments(
    LoadAppointmentsEvent event,
    Emitter<AppointmentsState> emit,
  ) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      emit(AppointmentsLoadingState());
      ++_subscriptionGeneration;
      _subscribedUserId = null;
      await _bookingsSubscription?.cancel();
      _bookingsSubscription = null;
      emit(AppointmentsErrorState('User not authenticated'));
      return;
    }

    final generation = ++_subscriptionGeneration;
    _latestSnapshotVersion = 0;
    final alreadyLoadedForUser =
        _subscribedUserId == user.uid && state is AppointmentsLoadedState;
    if (!alreadyLoadedForUser) emit(AppointmentsLoadingState());
    await _bookingsSubscription?.cancel();
    _subscribedUserId = user.uid;

    try {
      _bookingsSubscription = FirebaseFirestore.instance
          .collectionGroup('bookings')
          .where('userId', isEqualTo: user.uid)
          .orderBy('createdAt', descending: true)
          .snapshots()
          .listen(
        (snapshot) {
          if (isClosed) return;
          final version = ++_latestSnapshotVersion;
          add(_BookingsSnapshotReceived(
            snapshot: snapshot,
            userId: user.uid,
            generation: generation,
            version: version,
          ));
        },
        onError: (Object error) {
          if (isClosed) return;
          add(_BookingsStreamFailed(
            error: error,
            generation: generation,
          ));
        },
      );
    } catch (error) {
      emit(AppointmentsErrorState('Failed to load appointments: $error'));
    }
  }

  Future<void> _onBookingsSnapshotReceived(
    _BookingsSnapshotReceived event,
    Emitter<AppointmentsState> emit,
  ) async {
    if (!_isCurrentSnapshot(event)) return;

    try {
      final appointments = await Future.wait(
        event.snapshot.docs.map(_appointmentFromBooking),
      );

      if (!_isCurrentSnapshot(event)) return;

      final now = DateTime.now();
      final upcoming = appointments.where((appointment) {
        final scheduledAt = appointment.scheduledAt;
        final status = appointment.status.toLowerCase();
        final isCancelled = status == 'cancelled' || status == 'canceled';
        return scheduledAt != null &&
            scheduledAt.isAfter(now) &&
            !isCancelled;
      }).toList()
        ..sort((a, b) => a.scheduledAt!.compareTo(b.scheduledAt!));

      final past = appointments.where((appointment) {
        final scheduledAt = appointment.scheduledAt;
        return scheduledAt != null && !scheduledAt.isAfter(now);
      }).toList()
        ..sort((a, b) => b.scheduledAt!.compareTo(a.scheduledAt!));

      final currentState = state;
      final showUpcoming = currentState is AppointmentsLoadedState
          ? currentState.showUpcoming
          : true;
      emit(AppointmentsLoadedState(
        upcomingAppointments: upcoming,
        pastAppointments: past,
        showUpcoming: showUpcoming,
      ));
    } catch (error) {
      if (_isCurrentSnapshot(event)) {
        emit(AppointmentsErrorState('Failed to load appointments: $error'));
      }
    }
  }

  Future<Appointment> _appointmentFromBooking(
    QueryDocumentSnapshot<Map<String, dynamic>> booking,
  ) async {
    final data = booking.data();
    final doctorRef = booking.reference.parent.parent;
    var doctorName = 'Unknown Doctor';
    var specialty = 'Unknown specialty';

    if (doctorRef != null) {
      try {
        final doctorSnapshot = await doctorRef.get();
        final doctorData = doctorSnapshot.data();
        final personal = doctorData?['personal'];
        if (personal is Map<String, dynamic>) {
          doctorName = personal['fullName']?.toString() ?? doctorName;
          specialty = personal['department']?.toString() ?? specialty;
        }
      } catch (error) {
        print(
          'Unable to load doctor ${doctorRef.id} for booking ${booking.id}: $error',
        );
      }
    }

    return Appointment(
      id: booking.id,
      doctorId: doctorRef?.id ?? 'unknown',
      doctorName: doctorName,
      specialty: specialty,
      date: data['date']?.toString() ?? '',
      time: data['slot']?.toString() ?? '',
      status: data['status']?.toString() ?? 'Pending',
      patientName: data['userName']?.toString() ?? 'Unknown Patient',
      reviewed: data['reviewed'] == true,
      paymentMethod: data['paymentMethod']?.toString(),
      paymentStatus: data['paymentStatus']?.toString(),
    );
  }

  bool _isCurrentSnapshot(_BookingsSnapshotReceived event) {
    return !isClosed &&
        event.generation == _subscriptionGeneration &&
        event.version == _latestSnapshotVersion &&
        FirebaseAuth.instance.currentUser?.uid == event.userId;
  }

  void _onBookingsStreamFailed(
    _BookingsStreamFailed event,
    Emitter<AppointmentsState> emit,
  ) {
    if (event.generation == _subscriptionGeneration) {
      emit(AppointmentsErrorState(
        'Failed to load appointments: ${event.error}',
      ));
    }
  }

  void _onToggleAppointments(
    ToggleAppointmentsEvent event,
    Emitter<AppointmentsState> emit,
  ) {
    if (state is AppointmentsLoadedState) {
      final currentState = state as AppointmentsLoadedState;
      emit(AppointmentsLoadedState(
        upcomingAppointments: currentState.upcomingAppointments,
        pastAppointments: currentState.pastAppointments,
        showUpcoming: event.showUpcoming,
      ));
    }
  }

  @override
  Future<void> close() async {
    await _bookingsSubscription?.cancel();
    await super.close();
  }
}

class _BookingsSnapshotReceived extends AppointmentsEvent {
  final QuerySnapshot<Map<String, dynamic>> snapshot;
  final String userId;
  final int generation;
  final int version;

  _BookingsSnapshotReceived({
    required this.snapshot,
    required this.userId,
    required this.generation,
    required this.version,
  });
}

class _BookingsStreamFailed extends AppointmentsEvent {
  final Object error;
  final int generation;

  _BookingsStreamFailed({required this.error, required this.generation});
}
