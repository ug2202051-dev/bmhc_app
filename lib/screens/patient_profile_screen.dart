import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';

class PatientProfileScreen extends StatelessWidget {
  const PatientProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Patient Profile'), elevation: 0),
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          final patient = authProvider.currentPatient;

          if (patient == null) {
            return const Center(
              child: Text('No patient is currently logged in'),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1E88E5), Color(0xFF1565C0)],
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 34,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.person,
                          size: 36,
                          color: Color(0xFF1E88E5),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        patient.name,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        patient.email,
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                _infoCard(
                  icon: Icons.badge,
                  title: 'Patient ID',
                  value: patient.id,
                ),
                _infoCard(
                  icon: Icons.phone,
                  title: 'Phone',
                  value: patient.phone,
                ),
                _infoCard(
                  icon: Icons.fingerprint,
                  title: 'National Health ID',
                  value: patient.nationalHealthId ?? 'N/A',
                ),
                _infoCard(
                  icon: Icons.payments,
                  title: 'Government Funded',
                  value: patient.governmentFunded,
                ),
                _infoCard(
                  icon: Icons.calendar_today,
                  title: 'Registered At',
                  value: patient.registrationDate.toString(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF1E88E5).withValues(alpha: 0.15),
          child: Icon(icon, color: const Color(0xFF1E88E5)),
        ),
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }
}
