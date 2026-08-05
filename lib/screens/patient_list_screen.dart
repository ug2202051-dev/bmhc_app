import 'package:flutter/material.dart';

import '../models/models.dart';
import '../services/backend_service.dart';

class PatientListScreen extends StatelessWidget {
  PatientListScreen({super.key});

  final BackendService _backendService = BackendService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Patients'), elevation: 0),
      body: FutureBuilder<List<Patient>>(
        future: _backendService.getPatients(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Failed to load patients'));
          }

          final patients = snapshot.data ?? <Patient>[];
          if (patients.isEmpty) {
            return const Center(child: Text('No patients available'));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: patients.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final patient = patients[index];
              return Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color(
                      0xFF1E88E5,
                    ).withValues(alpha: 0.15),
                    child: const Icon(Icons.person, color: Color(0xFF1E88E5)),
                  ),
                  title: Text(patient.name),
                  subtitle: Text('${patient.email}\n${patient.phone}'),
                  isThreeLine: true,
                  trailing: Text(
                    patient.nationalHealthId ?? 'N/A',
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
