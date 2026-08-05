import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/app_provider.dart';
import 'doctor_selection_screen.dart';

class DepartmentScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Select Department"), elevation: 0),
      body: Consumer<AppProvider>(
        builder: (context, appProvider, child) {
          if (appProvider.selectedHospital == null) {
            return Center(child: Text("Please select a hospital first"));
          }

          List<Department> departments = appProvider.getDepartmentsByHospital(
            appProvider.selectedHospital!.id,
          );

          if (departments.isEmpty) {
            return Center(child: Text("No departments available"));
          }

          return Column(
            children: [
              // Header
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1E88E5), Color(0xFF1565C0)],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Choose a Department",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      appProvider.selectedHospital!.name,
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              // Department List
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.all(12),
                  itemCount: departments.length,
                  itemBuilder: (context, index) {
                    Department department = departments[index];
                    return GestureDetector(
                      onTap: () {
                        appProvider.selectDepartment(department);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DoctorSelectionScreen(),
                          ),
                        );
                      },
                      child: Card(
                        margin: EdgeInsets.symmetric(vertical: 8),
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Color(0xFF1E88E5).withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 50,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Color(
                                          0xFF43A047,
                                        ).withOpacity(0.1),
                                      ),
                                      child: Icon(
                                        Icons.domain,
                                        color: Color(0xFF43A047),
                                        size: 28,
                                      ),
                                    ),
                                    SizedBox(width: 16),
                                    Text(
                                      department.name,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF1E88E5),
                                      ),
                                    ),
                                  ],
                                ),
                                Icon(
                                  Icons.arrow_forward_ios,
                                  color: Color(0xFF1E88E5),
                                  size: 18,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
