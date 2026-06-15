// lib/doctor_list_screen.dart

import 'package:flutter/material.dart';
import 'data.dart';
import 'booking_screen.dart';

class DoctorListScreen extends StatelessWidget {
  final String categoryName;

  const DoctorListScreen({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    final List<Doctor> filteredDoctors = allDoctors
        .where((doc) => doc.specialty == categoryName)
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text("$categoryName Specialist")),
      body: filteredDoctors.isEmpty
          ? const Center(child: Text("No doctors found"))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredDoctors.length,
              itemBuilder: (context, index) {
                final doctor = filteredDoctors[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 4,
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: CircleAvatar(
                      radius: 35,
                      backgroundImage: NetworkImage(
                        doctor.image,
                      ), // এই লাইনটি ছবি লোড করবে
                      backgroundColor: Colors.grey.shade200,
                    ),
                    title: Text(
                      doctor.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          doctor.qualifications,
                          style: const TextStyle(
                            color: Colors.blueAccent,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              size: 16,
                              color: Colors.amber,
                            ),
                            Text(" ${doctor.rating} Rating"),
                          ],
                        ),
                      ],
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BookingScreen(doctor: doctor),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
