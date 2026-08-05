// Patient Model - with National Health ID Integration
class Patient {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String password;
  final String? nationalHealthId; // National Health ID
  final DateTime registrationDate;
  final String governmentFunded; // Policy: Free Treatment

  Patient({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    this.nationalHealthId,
    DateTime? registrationDate,
    String? governmentFunded,
  }) : governmentFunded = governmentFunded ?? '0.00',
       registrationDate = registrationDate ?? DateTime.now();
}

// Hospital Model - Government Hospital with Division
class Hospital {
  final String id;
  final String name;
  final String divisionId;
  final String division;
  final String address;
  final String phone;
  final List<String> departments;
  final bool isGovernmentHospital;
  final String fundingPolicy; // Tracks government funding

  Hospital({
    required this.id,
    required this.name,
    required this.divisionId,
    required this.division,
    required this.address,
    required this.phone,
    required this.departments,
    this.isGovernmentHospital = true,
    this.fundingPolicy = 'Government Funded - Free Treatment',
  });
}

// Division Model - Bangladesh Divisions
class Division {
  final String id;
  final String name;
  final String hospitalId; // Reference to primary hospital in division

  Division({required this.id, required this.name, required this.hospitalId});
}

// Department Model
class Department {
  final String id;
  final String name;
  final String hospitalId;
  final int totalAllocatedDoctors;
  final List<String> doctorIds;

  Department({
    required this.id,
    required this.name,
    required this.hospitalId,
    required this.totalAllocatedDoctors,
    required this.doctorIds,
  });
}

// Doctor Model - With strict 50-patient-per-day cap
class Doctor {
  final String id;
  final String name;
  final String specialization;
  final String hospitalId;
  final String departmentId;
  final int maxPatientsPerDay; // Government Policy: Max 50 per day
  final int currentDayPatientCount; // Resets daily
  final List<String> availableSlots;
  final DateTime lastResetDate;
  final bool isOnDuty;

  Doctor({
    required this.id,
    required this.name,
    required this.specialization,
    required this.hospitalId,
    required this.departmentId,
    this.maxPatientsPerDay = 50, // Government Policy Cap
    this.currentDayPatientCount = 0,
    required this.availableSlots,
    DateTime? lastResetDate,
    this.isOnDuty = true,
  }) : lastResetDate = lastResetDate ?? DateTime.now();

  /// Check if doctor has available slots for today
  bool get isAvailableToday {
    final today = DateTime.now();
    final shouldReset =
        lastResetDate.day != today.day ||
        lastResetDate.month != today.month ||
        lastResetDate.year != today.year;

    if (shouldReset) {
      return true; // Patient count resets daily
    }
    return currentDayPatientCount < maxPatientsPerDay;
  }

  /// Get remaining capacity for today
  int get remainingCapacityToday {
    if (!isAvailableToday) return 0;
    return maxPatientsPerDay - currentDayPatientCount;
  }

  /// Load percentage for display
  double get loadPercentage {
    return currentDayPatientCount / maxPatientsPerDay;
  }
}

// Appointment Model - With government tracking
class Appointment {
  final String id;
  final String patientId;
  final String nationalHealthId;
  final String doctorId;
  final String hospitalId;
  final String date;
  final String time;
  final String serialNumber;
  final String status; // Pending, Confirmed, Completed, Emergency, Cancelled
  final DateTime createdAt;
  final bool isEmergency;
  final double costToPatient; // Always $0.00 per policy
  final String fundingSource; // Government

  Appointment({
    required this.id,
    required this.patientId,
    required this.nationalHealthId,
    required this.doctorId,
    required this.hospitalId,
    required this.date,
    required this.time,
    required this.serialNumber,
    required this.status,
    required this.createdAt,
    this.isEmergency = false,
    this.costToPatient = 0.00, // Government Policy
    this.fundingSource = 'Government', // Centralized Government Database
  });
}

// LoadBalancing Model - For AI-based patient distribution
class HospitalLoadData {
  final String hospitalId;
  final String division;
  final int totalPatientsToday;
  final int maxCapacityToday;
  final double loadPercentage;
  final List<DepartmentLoad> departmentLoads;

  HospitalLoadData({
    required this.hospitalId,
    required this.division,
    required this.totalPatientsToday,
    required this.maxCapacityToday,
    required this.loadPercentage,
    required this.departmentLoads,
  });

  /// AI Helper: Check if hospital is overloaded
  bool get isOverloaded => loadPercentage > 0.85;

  /// AI Helper: Check if hospital has capacity
  bool get hasCapacity => loadPercentage < 0.75;
}

// Department Load Data for Load Balancing
class DepartmentLoad {
  final String departmentId;
  final String departmentName;
  final int availableDoctors;
  final int totalDoctorCapacity;
  final double loadPercentage;

  DepartmentLoad({
    required this.departmentId,
    required this.departmentName,
    required this.availableDoctors,
    required this.totalDoctorCapacity,
    required this.loadPercentage,
  });
}
