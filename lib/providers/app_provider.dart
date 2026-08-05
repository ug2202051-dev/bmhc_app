import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/backend_service.dart';
import '../services/data_service.dart';

class AppProvider extends ChangeNotifier {
  final BackendService _backendService = BackendService();
  List<Hospital> _hospitals = [];
  final Map<String, List<Department>> _departmentsByHospital = {};
  final Map<String, List<Doctor>> _doctorsByDepartment = {};
  bool _isLoading = false;
  String? _errorMessage;
  Hospital? _selectedHospital;
  Department? _selectedDepartment;
  Doctor? _selectedDoctor;
  String? _selectedDate;
  String? _selectedTime;
  String? _selectedSerialNumber;
  Appointment? _currentAppointment;

  Hospital? get selectedHospital => _selectedHospital;
  Department? get selectedDepartment => _selectedDepartment;
  Doctor? get selectedDoctor => _selectedDoctor;
  String? get selectedDate => _selectedDate;
  String? get selectedTime => _selectedTime;
  String? get selectedSerialNumber => _selectedSerialNumber;
  Appointment? get currentAppointment => _currentAppointment;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  AppProvider() {
    loadHospitals();
  }

  List<Hospital> get hospitals => _hospitals;

  Future<void> loadHospitals() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _hospitals = await _backendService.getHospitals();
    } catch (e) {
      _errorMessage = 'Failed to load hospitals';
      _hospitals = DataService.hospitals;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadDepartmentsByHospital(String hospitalId) async {
    if (_departmentsByHospital.containsKey(hospitalId)) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final departments = await _backendService.getDepartmentsByHospital(
        hospitalId,
      );
      _departmentsByHospital[hospitalId] = departments;
    } catch (e) {
      _errorMessage = 'Failed to load departments';
      _departmentsByHospital[hospitalId] = DataService.getDepartmentsByHospital(
        hospitalId,
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadDoctorsByDepartment(String departmentId) async {
    if (_doctorsByDepartment.containsKey(departmentId)) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final doctors = await _backendService.getDoctorsByDepartment(
        departmentId,
      );
      _doctorsByDepartment[departmentId] = doctors;
    } catch (e) {
      _errorMessage = 'Failed to load doctors';
      _doctorsByDepartment[departmentId] = DataService.getDoctorsByDepartment(
        departmentId,
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  List<Department> getDepartmentsByHospital(String hospitalId) {
    return _departmentsByHospital[hospitalId] ??
        DataService.getDepartmentsByHospital(hospitalId);
  }

  List<Doctor> getDoctorsByDepartment(String departmentId) {
    return _doctorsByDepartment[departmentId] ??
        DataService.getDoctorsByDepartment(departmentId);
  }

  void selectHospital(Hospital hospital) {
    _selectedHospital = hospital;
    _selectedDepartment = null;
    _selectedDoctor = null;
    loadDepartmentsByHospital(hospital.id);
    notifyListeners();
  }

  void selectDepartment(Department department) {
    _selectedDepartment = department;
    _selectedDoctor = null;
    loadDoctorsByDepartment(department.id);
    notifyListeners();
  }

  void selectDoctor(Doctor doctor) {
    _selectedDoctor = doctor;
    notifyListeners();
  }

  void selectDate(String date) {
    _selectedDate = date;
    notifyListeners();
  }

  void selectTime(String time) {
    _selectedTime = time;
    notifyListeners();
  }

  bool canProceedToBooking() {
    return _selectedHospital != null &&
        _selectedDepartment != null &&
        _selectedDoctor != null &&
        _selectedDate != null &&
        _selectedTime != null;
  }

  Future<bool> createAppointment(
    String patientId,
    String nationalHealthId,
  ) async {
    if (!canProceedToBooking()) {
      throw Exception('All required fields must be selected');
    }

    String serialNumber = await _backendService.generateSerialNumber();
    _selectedSerialNumber = serialNumber;

    _currentAppointment = Appointment(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      patientId: patientId,
      nationalHealthId: nationalHealthId,
      doctorId: _selectedDoctor!.id,
      hospitalId: _selectedHospital!.id,
      date: _selectedDate!,
      time: _selectedTime!,
      serialNumber: serialNumber,
      status: 'Confirmed',
      createdAt: DateTime.now(),
    );

    final saved = await _backendService.createAppointment(_currentAppointment!);
    if (!saved) {
      _currentAppointment = null;
      _selectedSerialNumber = null;
      notifyListeners();
      return false;
    }

    notifyListeners();
    return true;
  }

  void resetBooking() {
    _selectedHospital = null;
    _selectedDepartment = null;
    _selectedDoctor = null;
    _selectedDate = null;
    _selectedTime = null;
    _selectedSerialNumber = null;
    _currentAppointment = null;
    notifyListeners();
  }

  List<String> getAvailableDates() {
    List<String> dates = [];
    DateTime startDate = DateTime.now().add(Duration(days: 1));
    for (int i = 0; i < 30; i++) {
      dates.add(startDate.add(Duration(days: i)).toString().split(' ')[0]);
    }
    return dates;
  }

  List<String> getAvailableTimeSlots() {
    if (_selectedDoctor == null) return [];
    return _selectedDoctor!.availableSlots;
  }
}
