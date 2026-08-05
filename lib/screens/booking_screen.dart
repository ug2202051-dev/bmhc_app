import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/app_provider.dart';
import 'status_screen.dart';

class BookingScreen extends StatefulWidget {
  @override
  _BookingScreenState createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Book Appointment"), elevation: 0),
      body: Consumer2<AuthProvider, AppProvider>(
        builder: (context, authProvider, appProvider, child) {
          return SingleChildScrollView(
            child: Column(
              children: [
                // Header
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [ui.Color(0xFF1E88E5), ui.Color(0xFF1565C0)],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Confirm Your Appointment",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: ui.FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Complete the booking details below",
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                ),

                // Content
                Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Doctor Information
                      _buildSectionCard(
                        title: "Doctor Information",
                        icon: Icons.person,
                        children: [
                          _buildInfoRow(
                            "Doctor",
                            appProvider.selectedDoctor?.name ?? "Not selected",
                          ),
                          Divider(),
                          _buildInfoRow(
                            "Specialization",
                            appProvider.selectedDoctor?.specialization ??
                                "Not selected",
                          ),
                          Divider(),
                          _buildInfoRow(
                            "Hospital",
                            appProvider.selectedHospital?.name ??
                                "Not selected",
                          ),
                        ],
                      ),

                      SizedBox(height: 20),

                      // Date Selection
                      _buildSectionCard(
                        title: "Select Date",
                        icon: Icons.calendar_today,
                        children: [_buildDateSelector(appProvider, context)],
                      ),

                      SizedBox(height: 20),

                      // Time Selection
                      _buildSectionCard(
                        title: "Select Time",
                        icon: Icons.access_time,
                        children: [_buildTimeSelector(appProvider)],
                      ),

                      SizedBox(height: 30),

                      // Confirm Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: appProvider.canProceedToBooking()
                              ? () async {
                                  if (authProvider.currentPatient != null) {
                                    final created = await appProvider
                                        .createAppointment(
                                          authProvider.currentPatient!.id,
                                          authProvider
                                                  .currentPatient!
                                                  .nationalHealthId ??
                                              'N/A',
                                        );

                                    if (!context.mounted) return;

                                    if (created) {
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => StatusScreen(),
                                        ),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Failed to save appointment to backend',
                                          ),
                                        ),
                                      );
                                    }
                                  }
                                }
                              : null,
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: Text(
                            "Confirm Appointment",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: ui.FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 20),

                      // Info Box
                      Container(
                        padding: EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: ui.Color(0xFF1E88E5).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: ui.Color(0xFF1E88E5).withOpacity(0.3),
                          ),
                        ),
                        child: Text(
                          "✓ You will receive a serial number after confirmation\n✓ Appointment confirmation will be sent to your email\n✓ You can track your appointment status anytime",
                          style: TextStyle(
                            fontSize: 12,
                            color: ui.Color(0xFF1E88E5),
                            height: 1.6,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: ui.Color(0xFF1E88E5).withOpacity(0.3)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: ui.Color(0xFF1E88E5), size: 20),
                SizedBox(width: 10),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: ui.FontWeight.bold,
                    color: ui.Color(0xFF1E88E5),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey, fontSize: 14)),
          Text(
            value,
            style: TextStyle(
              color: ui.Color(0xFF1E88E5),
              fontSize: 14,
              fontWeight: ui.FontWeight.bold,
            ),
            textAlign: ui.TextAlign.end,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildDateSelector(AppProvider appProvider, BuildContext context) {
    List<String> dates = appProvider.getAvailableDates();

    return Column(
      children: [
        Text(
          appProvider.selectedDate ?? "Select a date",
          style: TextStyle(
            fontSize: 16,
            fontWeight: ui.FontWeight.bold,
            color: ui.Color(0xFF1E88E5),
          ),
        ),
        SizedBox(height: 12),
        SizedBox(
          height: 60,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: dates.length,
            itemBuilder: (context, index) {
              String date = dates[index];
              bool isSelected = appProvider.selectedDate == date;
              DateTime dateTime = DateTime.parse(date);
              String displayDate =
                  "${dateTime.day}/${dateTime.month}"; // DD/MM format

              return GestureDetector(
                onTap: () {
                  appProvider.selectDate(date);
                },
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 6),
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected ? ui.Color(0xFF1E88E5) : Colors.white,
                    border: Border.all(
                      color: isSelected
                          ? ui.Color(0xFF1E88E5)
                          : ui.Color(0xFF1E88E5).withOpacity(0.3),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        displayDate,
                        style: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : ui.Color(0xFF1E88E5),
                          fontWeight: ui.FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTimeSelector(AppProvider appProvider) {
    List<String> times = appProvider.getAvailableTimeSlots();

    if (times.isEmpty) {
      return Center(
        child: Text(
          "Please select a doctor to see available times",
          style: TextStyle(color: Colors.grey),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: times.map((time) {
            bool isSelected = appProvider.selectedTime == time;
            return GestureDetector(
              onTap: () {
                appProvider.selectTime(time);
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? ui.Color(0xFF1E88E5) : Colors.white,
                  border: Border.all(
                    color: isSelected
                        ? ui.Color(0xFF1E88E5)
                        : ui.Color(0xFF1E88E5).withOpacity(0.3),
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  time,
                  style: TextStyle(
                    color: isSelected ? Colors.white : ui.Color(0xFF1E88E5),
                    fontWeight: ui.FontWeight.bold,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
