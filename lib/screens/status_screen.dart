import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../providers/auth_provider.dart';
import 'dashboard_screen.dart';

class StatusScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Appointment Confirmed"),
          elevation: 0,
          automaticallyImplyLeading: false,
        ),
        body: Consumer2<AppProvider, AuthProvider>(
          builder: (context, appProvider, authProvider, child) {
            final appointment = appProvider.currentAppointment;

            return SingleChildScrollView(
              child: Column(
                children: [
                  // Success Header
                  Container(
                    padding: EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [ui.Color(0xFF43A047), ui.Color(0xFF2E7D32)],
                      ),
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                          child: Icon(
                            Icons.check_circle,
                            color: ui.Color(0xFF43A047),
                            size: 50,
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          "Appointment Confirmed!",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: ui.FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Your appointment has been successfully scheduled",
                          style: TextStyle(fontSize: 14, color: Colors.white70),
                          textAlign: ui.TextAlign.center,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 30),

                  // Serial Number Card
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: ui.Color(0xFF43A047),
                          width: 3,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        color: ui.Color(0xFF43A047).withOpacity(0.05),
                      ),
                      padding: EdgeInsets.all(30),
                      child: Column(
                        children: [
                          Text(
                            "Your Serial Number",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                              fontWeight: ui.FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 15),
                          Text(
                            appointment?.serialNumber ?? "N/A",
                            style: TextStyle(
                              fontSize: 56,
                              fontWeight: ui.FontWeight.bold,
                              color: ui.Color(0xFF43A047),
                              letterSpacing: 4,
                            ),
                          ),
                          SizedBox(height: 15),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: ui.Color(0xFF43A047),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              appointment?.status ?? "Confirmed",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: ui.FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 30),

                  // Appointment Details
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: ui.Color(0xFF1E88E5).withOpacity(0.3),
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: EdgeInsets.all(20),
                      child: Column(
                        children: [
                          _buildDetailRow(
                            "Doctor",
                            appProvider.selectedDoctor?.name ?? "N/A",
                            Icons.person,
                          ),
                          Divider(),
                          _buildDetailRow(
                            "Specialization",
                            appProvider.selectedDoctor?.specialization ?? "N/A",
                            Icons.domain,
                          ),
                          Divider(),
                          _buildDetailRow(
                            "Hospital",
                            appProvider.selectedHospital?.name ?? "N/A",
                            Icons.local_hospital,
                          ),
                          Divider(),
                          _buildDetailRow(
                            "Division",
                            appProvider.selectedHospital?.division ?? "N/A",
                            Icons.location_on,
                          ),
                          Divider(),
                          _buildDetailRow(
                            "Date",
                            appProvider.selectedDate ?? "N/A",
                            Icons.calendar_today,
                          ),
                          Divider(),
                          _buildDetailRow(
                            "Time",
                            appProvider.selectedTime ?? "N/A",
                            Icons.access_time,
                          ),
                          Divider(),
                          _buildDetailRow(
                            "Patient Name",
                            authProvider.currentPatient?.name ?? "N/A",
                            Icons.account_circle,
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 30),

                  // Important Notes
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.blue.withOpacity(0.3)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Important Notes",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: ui.FontWeight.bold,
                              color: ui.Color(0xFF1E88E5),
                            ),
                          ),
                          SizedBox(height: 12),
                          _buildNote(
                            "Please arrive 15 minutes before your appointment",
                          ),
                          SizedBox(height: 8),
                          _buildNote(
                            "Keep your serial number safe for reference",
                          ),
                          SizedBox(height: 8),
                          _buildNote(
                            "Confirmation details have been sent to your email",
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 30),

                  // Buttons
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DashboardScreen(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              backgroundColor: ui.Color(0xFF1E88E5),
                            ),
                            child: Text(
                              "Back to Dashboard",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: ui.FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            onPressed: () {
                              appProvider.resetBooking();
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DashboardScreen(),
                                ),
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              side: BorderSide(
                                color: ui.Color(0xFF1E88E5),
                                width: 2,
                              ),
                            ),
                            child: Text(
                              "Book Another Appointment",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: ui.FontWeight.bold,
                                color: ui.Color(0xFF1E88E5),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 30),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, IconData icon) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: ui.Color(0xFF1E88E5), size: 24),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    fontWeight: ui.FontWeight.w500,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    color: ui.Color(0xFF1E88E5),
                    fontWeight: ui.FontWeight.bold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNote(String note) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.check_circle, color: Colors.blue, size: 18),
        SizedBox(width: 12),
        Expanded(
          child: Text(
            note,
            style: TextStyle(fontSize: 13, color: Colors.blue, height: 1.4),
          ),
        ),
      ],
    );
  }
}
