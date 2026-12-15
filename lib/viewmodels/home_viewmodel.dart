
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:vistacall/bloc/home/home_bloc.dart';
// import 'package:vistacall/bloc/home/home_event.dart';
// import 'package:vistacall/bloc/home/home_state.dart';
import 'package:vistacall/bloc/doctor_list/doctor_list_bloc.dart';
import 'package:vistacall/bloc/doctor_list/doctor_list_state.dart';
import 'package:vistacall/data/models/doctor.dart';
import 'package:vistacall/data/models/doctor_category.dart';
import 'package:vistacall/data/models/appointment.dart';
import 'package:vistacall/utils/constants.dart';

class HomeViewModel extends ChangeNotifier {
  static const Map<String, List<String>> _specialtyAliases = {
    'cardiology': ['cardiology', 'cardiologist', 'cardiac', 'heart'],
    'dermatology': ['dermatology', 'dermatologist', 'skin'],
    'neurology': ['neurology', 'neurologist', 'neuro', 'brain'],
    'pediatrics': [
      'pediatrics',
      'pediatrician',
      'pediatric',
      'paediatrics',
      'paediatrician',
      'child',
      'childspecialist',
    ],
    'dental': ['dental', 'dentist', 'dentistry'],
    'oncology': ['oncology', 'oncologist', 'cancer'],
    'gynecology': [
      'gynecology',
      'gynaecology',
      'gynecologist',
      'gynaecologist',
      'women',
    ],
    'orthopedics': [
      'orthopedics',
      'orthopedic',
      'orthopaedics',
      'orthopaedic',
      'bone',
    ],
    'ent': ['ent', 'otolaryngology', 'earnosethroat'],
  };

  final HomeBloc _homeBloc;
  final DoctorListBloc _doctorListBloc;
  StreamSubscription<HomeState>? _homeSubscription;
  StreamSubscription<DoctorListState>? _doctorListSubscription;
  
  // Private state
  String _searchQuery = '';
  List<DoctorCategory> _filteredCategories = [];
  List<DoctorModel> _filteredDoctors = [];
  bool _isInitialized = false;
  bool _isLoading = false;

  // Public getters
  String get searchQuery => _searchQuery;
  List<DoctorCategory> get filteredCategories => _filteredCategories;
  List<DoctorModel> get filteredDoctors => _filteredDoctors;
  bool get isLoading => _isLoading;
  bool get hasSearchResults => _filteredCategories.isNotEmpty || _filteredDoctors.isNotEmpty;
  int get searchResultCount => _filteredCategories.length + _filteredDoctors.length;

  HomeViewModel(this._homeBloc, this._doctorListBloc) {
    _initialize();
  }

  HomeBloc get homeBloc => _homeBloc;

  /// Initialize ViewModel and set up listeners
  void _initialize() {
    if (_isInitialized) return;
    
    _isInitialized = true;
    _setupStreamListeners();
    _loadInitialData();
  }

  /// Set up listeners for Home data.
  void _setupStreamListeners() {
    _homeSubscription = _homeBloc.stream.listen((state) {
      print('HomeBloc state changed: ${state.runtimeType}');
      _handleHomeBlocState(state);
    });
    _doctorListSubscription = _doctorListBloc.stream.listen((state) {
      if (state is DoctorListLoaded) {
        _filterData();
        notifyListeners();
      }
    });
  }

  /// Load initial data
  void _loadInitialData() {
    _isLoading = true;
    notifyListeners();
    
    _homeBloc.add( LoadHomeData());
  }

  /// Handle HomeBloc state changes
  void _handleHomeBlocState(HomeState state) {
    _isLoading = state is HomeLoading;
    
    if (state is HomeLoaded) {
      _filterData();
      notifyListeners();
    } else if (state is HomeError) {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Public method to update search query
  void setSearchQuery(String query) {
    _searchQuery = query.toLowerCase().trim();
    print('Search query updated: $_searchQuery');
    _filterData();
    notifyListeners();
  }

  /// Public method to clear search
  void clearSearch() {
    setSearchQuery('');
  }

  /// Public method to refresh data
  void refreshData() {
    _loadInitialData();
  }

  /// Filter data based on current search query
  void _filterData() {
    final homeState = _homeBloc.state;

    if (homeState is! HomeLoaded) {
      _filteredCategories = [];
      _filteredDoctors = [];
      return;
    }

    if (_normalizeSearchText(_searchQuery).isEmpty) {
      _filteredCategories = [];
      _filteredDoctors = [];
    } else {
      _filterCategoriesAndDoctors(homeState);
    }
  }

  /// Filter categories and doctors logic
  void _filterCategoriesAndDoctors(HomeLoaded homeState) {
    final matchingCategories = homeState.doctorCategories
        .where((category) => _matchesSearch(_searchQuery, category.title))
        .toList();
    _filteredCategories = matchingCategories;

    final doctorListState = _doctorListBloc.state;
    final selectedPriceRange = doctorListState is DoctorListLoaded
        ? doctorListState.selectedPriceRange
        : null;
    final availableDoctors = selectedPriceRange == null ||
            selectedPriceRange.isEmpty
        ? homeState.doctors
        : homeState.doctors
            .where((doctor) => _matchesPriceRange(doctor, selectedPriceRange))
            .toList();

    final normalizedQuery = _normalizeSearchText(_searchQuery);
    _filteredDoctors = availableDoctors.where((doctor) {
      final fullName = doctor.personal['fullName']?.toString() ?? '';
      final department = doctor.personal['department']?.toString() ?? '';
      final matchesName =
          _normalizeSearchText(fullName).contains(normalizedQuery);
      final matchesDepartment = _matchesSearch(_searchQuery, department);
      final matchesCategory = matchingCategories.any(
        (category) => _sameSpecialty(category.title, department),
      );

      return matchesName || matchesDepartment || matchesCategory;
    }).toList();
  }

  bool _matchesPriceRange(DoctorModel doctor, String range) {
    final fee = num.tryParse(doctor.availability['fees']?.toString() ?? '');
    if (fee == null) return false;

    switch (range) {
      case '100 - 500':
        return fee >= 100 && fee <= 500;
      case '500 - 1000':
        return fee > 500 && fee <= 1000;
      case '1000 - 2000':
        return fee > 1000 && fee <= 2000;
      case '2000 - 3000':
        return fee > 2000 && fee <= 3000;
      case '3000+':
        return fee > 3000;
      default:
        return true;
    }
  }

  bool _matchesSearch(String query, String value) {
    final normalizedQuery = _normalizeSearchText(query);
    final normalizedValue = _normalizeSearchText(value);
    if (normalizedQuery.isEmpty || normalizedValue.isEmpty) return false;

    if (normalizedValue.contains(normalizedQuery)) return true;

    final queryGroup = _specialtyGroup(normalizedQuery, allowPartial: true);
    final valueGroup = _specialtyGroup(normalizedValue);
    return queryGroup != null && queryGroup == valueGroup;
  }

  bool _sameSpecialty(String first, String second) {
    final normalizedFirst = _normalizeSearchText(first);
    final normalizedSecond = _normalizeSearchText(second);
    if (normalizedFirst.isEmpty || normalizedSecond.isEmpty) return false;
    if (normalizedFirst == normalizedSecond) return true;

    final firstGroup = _specialtyGroup(normalizedFirst);
    final secondGroup = _specialtyGroup(normalizedSecond);
    return firstGroup != null && firstGroup == secondGroup;
  }

  String? _specialtyGroup(String value, {bool allowPartial = false}) {
    for (final entry in _specialtyAliases.entries) {
      final matches = entry.value.any((alias) {
        if (value.contains(alias)) return true;
        return allowPartial && alias.startsWith(value);
      });
      if (matches) return entry.key;
    }
    return null;
  }

  String _normalizeSearchText(String value) {
    return value.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
  }

  /// Get all categories from Home state
  List<DoctorCategory> getDoctorCategories(HomeState state) {
    if (state is HomeLoaded) return state.doctorCategories;
    return [];
  }

  /// Get appointments from Home state
  List<Appointment> getAppointments(HomeState state) {
    if (state is HomeLoaded) return state.appointments;
    return [];
  }

  /// State checkers
  bool isHomeLoading(HomeState state) => state is HomeLoading;
  String? getHomeError(HomeState state) => state is HomeError ? state.message : null;

  /// Navigate to department doctors list
  void navigateToDepartment(BuildContext context, String categoryTitle) {
    final department = _getDepartmentFromCategory(categoryTitle);
    Navigator.pushNamed(
      context,
      AppConstants.doctorsRoute,
      arguments: department,
    );
  }

  /// Map category title to department name
  String _getDepartmentFromCategory(String title) {
    switch (title.toLowerCase()) {
      case 'heart':
      case 'cardiology':
        return 'Cardiology';
      case 'skin':
      case 'dermatology':
        return 'Dermatology';
      case 'brain':
      case 'neurology':
        return 'Neurology';
      case 'child':
      case 'pediatrician':
      case 'child specialist':
        return 'Child specialist';
      case 'dental':
        return 'Dental';
      case 'onc':
      case 'oncologist':
        return 'Oncologists';
      default:
        return title;
    }
  }

  @override
  void dispose() {
    print('HomeViewModel disposed');
    unawaited(_homeSubscription?.cancel());
    unawaited(_doctorListSubscription?.cancel());
    super.dispose();
  }
}
