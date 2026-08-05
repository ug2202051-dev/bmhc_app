import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/backend_config.dart';
import '../models/models.dart';
import 'data_service.dart';

class BackendService {
  Future<List<Hospital>> getHospitals() async {
    if (BackendConfig.useMockBackend) {
      return DataService.hospitals;
    }

    final list = await _fetchListFromAnyEndpoint([
      Uri.parse('${BackendConfig.baseUrl}/hospitals'),
    ]);

    if (list == null) {
      return DataService.hospitals;
    }

    return list.map(_hospitalFromJson).toList();
  }

  Future<List<Department>> getDepartmentsByHospital(String hospitalId) async {
    if (BackendConfig.useMockBackend) {
      return DataService.getDepartmentsByHospital(hospitalId);
    }

    final list = await _fetchListFromAnyEndpoint([
      Uri.parse('${BackendConfig.baseUrl}/hospitals/$hospitalId/departments'),
      Uri.parse('${BackendConfig.baseUrl}/departments?hospitalId=$hospitalId'),
    ]);

    if (list == null) {
      return DataService.getDepartmentsByHospital(hospitalId);
    }

    if (list.isEmpty) {
      return DataService.getDepartmentsByHospital(hospitalId);
    }

    return list
        .map(_departmentFromJson)
        .where((d) => d.hospitalId == hospitalId)
        .toList();
  }

  Future<List<Doctor>> getDoctorsByDepartment(String departmentId) async {
    if (BackendConfig.useMockBackend) {
      return DataService.getDoctorsByDepartment(departmentId);
    }

    final list = await _fetchListFromAnyEndpoint([
      Uri.parse('${BackendConfig.baseUrl}/departments/$departmentId/doctors'),
      Uri.parse('${BackendConfig.baseUrl}/doctors?departmentId=$departmentId'),
    ]);

    if (list == null) {
      return DataService.getDoctorsByDepartment(departmentId);
    }

    if (list.isEmpty) {
      return DataService.getDoctorsByDepartment(departmentId);
    }

    return list
        .map(_doctorFromJson)
        .where((d) => d.departmentId == departmentId)
        .toList();
  }

  Future<String> generateSerialNumber() async {
    if (BackendConfig.useMockBackend) {
      return DataService.generateSerialNumber();
    }

    final response = await _safeGet(
      Uri.parse('${BackendConfig.baseUrl}/appointments/next-serial'),
    );

    if (response == null || response.statusCode != 200) {
      return DataService.generateSerialNumber();
    }

    final decoded = jsonDecode(response.body);
    if (decoded is Map<String, dynamic>) {
      final serial =
          decoded['serialNumber'] ?? decoded['serial'] ?? decoded['nextSerial'];
      if (serial != null) {
        return serial.toString();
      }
    }

    return DataService.generateSerialNumber();
  }

  Future<List<Patient>> getPatients() async {
    if (BackendConfig.useMockBackend) {
      return DataService.patients;
    }

    final list = await _fetchListFromAnyEndpoint([
      Uri.parse('${BackendConfig.baseUrl}/patients'),
    ]);

    if (list == null || list.isEmpty) {
      return DataService.patients;
    }

    return list.map(_patientFromJson).toList();
  }

  Future<Patient?> login(String email, String password) async {
    if (BackendConfig.useMockBackend) {
      return DataService.authenticatePatient(email, password);
    }

    final response = await _safePostJson(
      Uri.parse('${BackendConfig.baseUrl}/auth/login'),
      {'email': email, 'password': password},
    );

    if (response == null) {
      return DataService.authenticatePatient(email, password);
    }

    if (response.statusCode != 200) return null;

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final patientData =
        (data['patient'] ?? data['user']) as Map<String, dynamic>?;
    if (patientData == null) return null;

    return _patientFromJson(patientData);
  }

  Future<Patient?> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String confirmPassword,
  }) async {
    final nationalHealthId = _generateNationalHealthId();

    if (BackendConfig.useMockBackend) {
      final patient = Patient(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        email: email,
        phone: phone,
        password: password,
        nationalHealthId: nationalHealthId,
        governmentFunded: '0.00',
      );

      final ok = DataService.registerPatient(patient);
      return ok ? patient : null;
    }

    final response = await _safePostJson(
      Uri.parse('${BackendConfig.baseUrl}/auth/register'),
      {
        'name': name,
        'email': email,
        'phone': phone,
        'password': password,
        'confirmPassword': confirmPassword,
        'nationalHealthId': nationalHealthId,
        'governmentFunded': '0.00',
      },
    );

    if (response == null) {
      final patient = Patient(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        email: email,
        phone: phone,
        password: password,
        nationalHealthId: nationalHealthId,
        governmentFunded: '0.00',
      );

      final ok = DataService.registerPatient(patient);
      return ok ? patient : null;
    }

    if (response.statusCode != 201) return null;

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final patientData =
        (data['patient'] ?? data['user']) as Map<String, dynamic>?;
    if (patientData == null) return null;

    return _patientFromJson(patientData);
  }

  Future<bool> createAppointment(Appointment appointment) async {
    if (BackendConfig.useMockBackend) {
      // For now, mock layer stores appointment only in provider state.
      // This keeps app runnable until API is connected.
      return true;
    }

    final response =
        await _safePostJson(Uri.parse('${BackendConfig.baseUrl}/bookings'), {
          'user_id': appointment.patientId,
          'doctor_id': appointment.doctorId,
          'hospital_id': appointment.hospitalId,
          'booking_date': appointment.date,
          'booking_time': appointment.time,
          'notes': appointment.isEmergency ? 'Emergency appointment' : null,
        });

    if (response == null) {
      return true;
    }

    return response.statusCode == 200 || response.statusCode == 201;
  }

  String _generateNationalHealthId() {
    final now = DateTime.now();
    final seed = now.millisecondsSinceEpoch.toString().substring(7);
    return 'BD-001-${now.year}-$seed';
  }

  Patient _patientFromJson(Map<String, dynamic> json) {
    return Patient(
      id: json['id'].toString(),
      name: (json['name'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      phone: (json['phone'] ?? '').toString(),
      password: (json['password'] ?? '').toString(),
      nationalHealthId: (json['nationalHealthId'] ?? json['national_health_id'])
          ?.toString(),
      governmentFunded:
          (json['governmentFunded'] ?? json['government_funded'] ?? '0.00')
              .toString(),
    );
  }

  Hospital _hospitalFromJson(Map<String, dynamic> json) {
    final departmentsRaw = json['departments'];
    final departments = departmentsRaw is List
        ? departmentsRaw.map((e) => e.toString()).toList()
        : <String>[];

    return Hospital(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      divisionId:
          (json['divisionId'] ?? json['division_id'] ?? json['division'] ?? '')
              .toString(),
      division: (json['divisionName'] ?? json['division'] ?? '').toString(),
      address: (json['address'] ?? '').toString(),
      phone: (json['phone'] ?? '').toString(),
      departments: departments,
      isGovernmentHospital: _toBool(json['isGovernmentHospital'], true),
      fundingPolicy:
          (json['fundingPolicy'] ?? 'Government Funded - Free Treatment Policy')
              .toString(),
    );
  }

  Department _departmentFromJson(Map<String, dynamic> json) {
    final doctorIdsRaw = json['doctorIds'];
    final doctorIds = doctorIdsRaw is List
        ? doctorIdsRaw.map((e) => e.toString()).toList()
        : <String>[];

    return Department(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      hospitalId: (json['hospitalId'] ?? json['hospital_id'] ?? '').toString(),
      totalAllocatedDoctors: _toInt(
        json['totalAllocatedDoctors'] ?? json['total_allocated_doctors'],
      ).clamp(0, 1000000),
      doctorIds: doctorIds,
    );
  }

  Doctor _doctorFromJson(Map<String, dynamic> json) {
    final slotsRaw = json['availableSlots'] ?? json['available_slots'];
    final availableSlots = slotsRaw is List
        ? slotsRaw.map((e) => e.toString()).toList()
        : <String>[];

    return Doctor(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      specialization: (json['specialization'] ?? '').toString(),
      hospitalId: (json['hospitalId'] ?? json['hospital_id'] ?? '').toString(),
      departmentId: (json['departmentId'] ?? json['department_id'] ?? '')
          .toString(),
      maxPatientsPerDay: _toInt(
        json['maxPatientsPerDay'] ?? json['max_patients_per_day'] ?? 50,
      ),
      currentDayPatientCount: _toInt(
        json['currentDayPatientCount'] ??
            json['current_day_patient_count'] ??
            0,
      ),
      availableSlots: availableSlots,
      isOnDuty: _toBool(json['isOnDuty'] ?? json['is_on_duty'], true),
    );
  }

  Future<http.Response?> _safeGet(Uri uri) async {
    try {
      return await http.get(uri, headers: {'Content-Type': 'application/json'});
    } catch (_) {
      return null;
    }
  }

  Future<http.Response?> _safePostJson(
    Uri uri,
    Map<String, dynamic> body,
  ) async {
    try {
      return await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );
    } catch (_) {
      return null;
    }
  }

  Future<List<Map<String, dynamic>>?> _fetchListFromAnyEndpoint(
    List<Uri> endpoints,
  ) async {
    for (final uri in endpoints) {
      final response = await _safeGet(uri);
      if (response == null) continue;
      if (response.statusCode < 200 || response.statusCode >= 300) continue;

      try {
        final decoded = jsonDecode(response.body);
        final list = _extractList(decoded);
        if (list != null) return list;
      } catch (_) {
        continue;
      }
    }

    return null;
  }

  List<Map<String, dynamic>>? _extractList(dynamic decoded) {
    if (decoded is List) {
      return decoded.whereType<Map<String, dynamic>>().toList();
    }

    if (decoded is Map<String, dynamic>) {
      final candidates = [
        decoded['data'],
        decoded['items'],
        decoded['results'],
        decoded['hospitals'],
        decoded['departments'],
        decoded['doctors'],
      ];

      for (final candidate in candidates) {
        if (candidate is List) {
          return candidate.whereType<Map<String, dynamic>>().toList();
        }
      }
    }

    return null;
  }

  int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) {
      return int.tryParse(value) ?? 0;
    }
    return 0;
  }

  bool _toBool(dynamic value, bool fallback) {
    if (value is bool) return value;
    if (value is num) return value != 0;
    if (value is String) {
      final normalized = value.toLowerCase();
      if (normalized == 'true' || normalized == '1') return true;
      if (normalized == 'false' || normalized == '0') return false;
    }
    return fallback;
  }
}
