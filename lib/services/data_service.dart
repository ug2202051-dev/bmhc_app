import 'package:shared_preferences/shared_preferences.dart';

import '../models/models.dart';

class DataService {
  // Divisions - Government of Bangladesh Administrative Divisions
  static final List<Division> divisions = [
    Division(id: '1', name: 'Dhaka', hospitalId: '1'),
    Division(id: '2', name: 'Chattagram', hospitalId: '2'),
    Division(id: '3', name: 'Khulna', hospitalId: '3'),
    Division(id: '4', name: 'Rajshahi', hospitalId: '4'),
    Division(id: '5', name: 'Syllet', hospitalId: '5'),
    Division(id: '6', name: 'Barisal', hospitalId: '6'),
    Division(id: '7', name: 'Rangpur', hospitalId: '7'),
    Division(id: '8', name: 'Mymensingh', hospitalId: '8'),
  ];

  // Standardized facilities for all divisional hospitals
  static const List<String> standardizedDepartmentNames = [
    'Cardiology',
    'Neurology',
    'Orthopedics',
    'General Surgery',
    'Pediatrics',
    'Medicine',
    'Gynecology & Obstetrics',
    'ENT',
    'Dermatology',
    'Ophthalmology',
    'Psychiatry',
    'Endocrinology',
    'Nephrology',
    'Pulmonology',
    'Emergency Medicine',
  ];

  // Government Hospitals - 8 Divisional Hospitals
  static final List<Hospital> hospitals = [
    Hospital(
      id: '1',
      name: 'Dhaka Medical College Hospital',
      divisionId: '1',
      division: 'Dhaka',
      address: 'Saifur Rahman Sarok, Dhaka 1000, Bangladesh',
      phone: '02-8613301',
      departments: List<String>.from(standardizedDepartmentNames),
      isGovernmentHospital: true,
      fundingPolicy: 'Government Funded - Free Treatment Policy',
    ),
    Hospital(
      id: '2',
      name: 'Chittagong Medical College Hospital',
      divisionId: '2',
      division: 'Chattagram',
      address: 'Anwary Road, Chittagong, Bangladesh',
      phone: '031-2518631',
      departments: List<String>.from(standardizedDepartmentNames),
      isGovernmentHospital: true,
      fundingPolicy: 'Government Funded - Free Treatment Policy',
    ),
    Hospital(
      id: '3',
      name: 'Khulna Medical College Hospital',
      divisionId: '3',
      division: 'Khulna',
      address: 'Khulna, Bangladesh',
      phone: '041-2815661',
      departments: List<String>.from(standardizedDepartmentNames),
      isGovernmentHospital: true,
      fundingPolicy: 'Government Funded - Free Treatment Policy',
    ),
    Hospital(
      id: '4',
      name: 'Rajshahi Medical College Hospital',
      divisionId: '4',
      division: 'Rajshahi',
      address: 'Rajshahi, Bangladesh',
      phone: '0721-770557',
      departments: List<String>.from(standardizedDepartmentNames),
      isGovernmentHospital: true,
      fundingPolicy: 'Government Funded - Free Treatment Policy',
    ),
    Hospital(
      id: '5',
      name: 'Sylhet Medical College Hospital',
      divisionId: '5',
      division: 'Syllet',
      address: 'Sylhet, Bangladesh',
      phone: '0821-712044',
      departments: List<String>.from(standardizedDepartmentNames),
      isGovernmentHospital: true,
      fundingPolicy: 'Government Funded - Free Treatment Policy',
    ),
    Hospital(
      id: '6',
      name: 'Barisal Medical College Hospital',
      divisionId: '6',
      division: 'Barisal',
      address: 'Barisal, Bangladesh',
      phone: '0431-2833753',
      departments: List<String>.from(standardizedDepartmentNames),
      isGovernmentHospital: true,
      fundingPolicy: 'Government Funded - Free Treatment Policy',
    ),
    Hospital(
      id: '7',
      name: 'Rangpur Medical College Hospital',
      divisionId: '7',
      division: 'Rangpur',
      address: 'Rangpur, Bangladesh',
      phone: '0521-62445',
      departments: List<String>.from(standardizedDepartmentNames),
      isGovernmentHospital: true,
      fundingPolicy: 'Government Funded - Free Treatment Policy',
    ),
    Hospital(
      id: '8',
      name: 'Mymensingh Medical College Hospital',
      divisionId: '8',
      division: 'Mymensingh',
      address: 'Mymensingh, Bangladesh',
      phone: '091-61556',
      departments: List<String>.from(standardizedDepartmentNames),
      isGovernmentHospital: true,
      fundingPolicy: 'Government Funded - Free Treatment Policy',
    ),
  ];

  // Departments and doctors are standardized for every hospital
  static final List<Department> departments = _buildStandardizedDepartments();

  // Doctors - GOVERNMENT POLICY: Maximum 50 patients per doctor per day
  static final List<Doctor> doctors = _buildStandardizedDoctors();

  static List<Department> _buildStandardizedDepartments() {
    final List<Department> result = [];
    int departmentIdCounter = 1;

    for (final hospital in hospitals) {
      for (final departmentName in standardizedDepartmentNames) {
        final deptId = departmentIdCounter.toString();
        final doctorId = departmentIdCounter.toString();

        result.add(
          Department(
            id: deptId,
            name: departmentName,
            hospitalId: hospital.id,
            totalAllocatedDoctors: 1,
            doctorIds: [doctorId],
          ),
        );

        departmentIdCounter++;
      }
    }

    return result;
  }

  static List<Doctor> _buildStandardizedDoctors() {
    const doctorNameBySpecialty = {
      'Cardiology': 'Dr. Ahmed',
      'Neurology': 'Dr. Fatima',
      'Orthopedics': 'Dr. Rahman',
      'General Surgery': 'Dr. Karim',
      'Pediatrics': 'Dr. Nasrin',
      'Medicine': 'Dr. Hasan',
      'Gynecology & Obstetrics': 'Dr. Sharmeen',
      'ENT': 'Dr. Imran',
      'Dermatology': 'Dr. Nabila',
      'Ophthalmology': 'Dr. Tanvir',
      'Psychiatry': 'Dr. Farzana',
      'Endocrinology': 'Dr. Mahmud',
      'Nephrology': 'Dr. Saima',
      'Pulmonology': 'Dr. Rafiq',
      'Emergency Medicine': 'Dr. Kawsar',
    };

    const defaultSlots = [
      '09:00',
      '09:30',
      '10:00',
      '10:30',
      '11:00',
      '14:00',
      '14:30',
      '15:00',
    ];

    final List<Doctor> result = [];

    for (int i = 0; i < departments.length; i++) {
      final dept = departments[i];
      final hospital = hospitals.firstWhere((h) => h.id == dept.hospitalId);
      final baseName = doctorNameBySpecialty[dept.name] ?? 'Dr. Specialist';

      result.add(
        Doctor(
          id: (i + 1).toString(),
          name: '$baseName ${hospital.division}',
          specialization: dept.name,
          hospitalId: dept.hospitalId,
          departmentId: dept.id,
          maxPatientsPerDay: 50,
          currentDayPatientCount: ((i * 7) % 45) + 3,
          availableSlots: defaultSlots,
          isOnDuty: true,
        ),
      );
    }

    return result;
  }

  // Registered Patients
  static final List<Patient> patients = [
    Patient(
      id: '1',
      name: 'Md Sanaul Hossen',
      email: 'sanaul@example.com',
      phone: '01326367983',
      password: 'password123',
      nationalHealthId: 'BD-001-2024-00001',
      governmentFunded: '0.00',
    ),
  ];

  // Serial number counter
  static int serialCounter = 100;
  static const String _serialCounterStorageKey = 'serial_counter';

  // LOAD BALANCING - AI Helper for fair patient distribution
  static HospitalLoadData getHospitalLoadData(String hospitalId) {
    final hospital = hospitals.firstWhere((h) => h.id == hospitalId);
    final hospitalDoctors = doctors
        .where((d) => d.hospitalId == hospitalId)
        .toList();

    int totalPatientsToday = 0;
    int maxCapacityToday = 0;

    for (var doc in hospitalDoctors) {
      totalPatientsToday += doc.currentDayPatientCount;
      maxCapacityToday += doc.maxPatientsPerDay;
    }

    double loadPercentage = maxCapacityToday > 0
        ? totalPatientsToday / maxCapacityToday
        : 0;

    List<DepartmentLoad> departmentLoads = [];
    for (var dept in departments.where((d) => d.hospitalId == hospitalId)) {
      int availableDocs = 0;
      int totalCapacity = 0;

      for (var docId in dept.doctorIds) {
        var doc = doctors.firstWhere((d) => d.id == docId);
        if (doc.isAvailableToday) availableDocs++;
        totalCapacity += doc.maxPatientsPerDay;
      }

      double deptLoad = totalCapacity > 0
          ? availableDocs / dept.totalAllocatedDoctors
          : 0;
      departmentLoads.add(
        DepartmentLoad(
          departmentId: dept.id,
          departmentName: dept.name,
          availableDoctors: availableDocs,
          totalDoctorCapacity: totalCapacity,
          loadPercentage: deptLoad,
        ),
      );
    }

    return HospitalLoadData(
      hospitalId: hospital.id,
      division: hospital.division,
      totalPatientsToday: totalPatientsToday,
      maxCapacityToday: maxCapacityToday,
      loadPercentage: loadPercentage,
      departmentLoads: departmentLoads,
    );
  }

  // Find best hospital with lowest load (Load Balancing)
  static Hospital? findLeastBusyHospital() {
    HospitalLoadData? leastBusy;

    for (var hospital in hospitals) {
      var loadData = getHospitalLoadData(hospital.id);
      if (leastBusy == null ||
          loadData.loadPercentage < leastBusy.loadPercentage) {
        leastBusy = loadData;
      }
    }

    if (leastBusy != null) {
      return hospitals.firstWhere((h) => h.id == leastBusy!.hospitalId);
    }
    return null;
  }

  // Helper methods
  static Division? getDivisionById(String id) {
    try {
      return divisions.firstWhere((d) => d.id == id);
    } catch (e) {
      return null;
    }
  }

  static Hospital? getHospitalById(String id) {
    try {
      return hospitals.firstWhere((h) => h.id == id);
    } catch (e) {
      return null;
    }
  }

  static List<Department> getDepartmentsByHospital(String hospitalId) {
    return departments.where((d) => d.hospitalId == hospitalId).toList();
  }

  static List<Doctor> getDoctorsByDepartment(String departmentId) {
    return doctors.where((d) => d.departmentId == departmentId).toList();
  }

  static Doctor? getDoctorById(String id) {
    try {
      return doctors.firstWhere((d) => d.id == id);
    } catch (e) {
      return null;
    }
  }

  static Future<String> generateSerialNumber() async {
    final prefs = await SharedPreferences.getInstance();
    final savedCounter = prefs.getInt(_serialCounterStorageKey);
    final currentCounter = savedCounter ?? serialCounter;
    final nextCounter = currentCounter + 1;

    await prefs.setInt(_serialCounterStorageKey, nextCounter);
    serialCounter = nextCounter;

    return nextCounter.toString();
  }

  static Patient? authenticatePatient(String email, String password) {
    try {
      return patients.firstWhere(
        (p) => p.email == email && p.password == password,
      );
    } catch (e) {
      return null;
    }
  }

  static bool registerPatient(Patient patient) {
    patients.add(patient);
    return true;
  }
}
