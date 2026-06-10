import 'package:flutter/material.dart';
import 'settings_page.dart';
import 'student_model.dart'; // Links to your student data definitions

class StudentDashboardPage extends StatelessWidget {
  // Mailbox slot configuration waiting to receive your class data object
  final StudentInformation profileData;

  const StudentDashboardPage({super.key, required this.profileData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7), 
      appBar: AppBar(
        title: const Text("Student Portal Dashboard"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
        automaticallyImplyLeading: false, // Locks screen navigation rollback
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Visual Cache System Badge
            Card(
              color: const Color(0xFFE8F5E9), 
              child: const Padding(
                padding: EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Icon(Icons.check_circle, color: Colors.green, size: 28),
                    SizedBox(width: 12),
                    Text(
                      "Local Record Verified & Cached!",
                      style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            const Text("ACTIVE PROFILE METRICS:", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
            const Divider(),
            const SizedBox(height: 16),
            
            // Extracting fields directly from your student instance!
                       GestureDetector(
              onTap: () {
                // This pushes your custom Figma-generated settings layout right onto your mobile viewport screen!
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const StudentSettingsPage()),
                );
              },
              child: Text(
                "Full Name: ${profileData.fullName}", 
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal), // Turned it teal so the student knows it is a clickable link!
              ),
            ),

            const SizedBox(height: 12),
            Text("Institutional Email: ${profileData.email}", style: const TextStyle(fontSize: 16, color: Colors.black54)),
            const SizedBox(height: 12),
            Text("System Reg Number: ${profileData.regNumber}", style: const TextStyle(fontSize: 14, fontFamily: 'monospace')),
            
            const Spacer(), 
            
            // SECURE LOGOUT BUTTON
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context); // Clears view stack and slides back to registration
              },
              icon: const Icon(Icons.logout),
              label: const Text("SECURE LOGOUT / RESET"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(50), 
              ),
            ),
          ],
        ),
      ),
    );
  }
}
