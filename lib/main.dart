import 'login_page.dart';
import 'dashboard.dart';
import 'package:flutter/material.dart';
import 'student_model.dart'; // IMPORTS CODE FROM STEP 1!

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MobileLoginPage(),
  ));
}

class StudentFormScreen extends StatefulWidget {
  const StudentFormScreen({super.key});

  @override
  State<StudentFormScreen> createState() => _StudentFormScreenState();
}

class _StudentFormScreenState extends State<StudentFormScreen> {
  // 2. These capture what the student types on their keyboard
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _idController = TextEditingController();
  
  String _appDisplayMessage = "No student registered yet.";
  void _clickRegisterButton() {
    // Triggers your validation engine using field properties
    StudentInformation activeStudent = StudentInformation(
      _nameController.text,
      _emailController.text,
      _idController.text,
    );

    bool isSaveSuccessful = activeStudent.saveLocalStorage();

    if (isSaveSuccessful == true) {
      // CLEAR ALL ERROR TEXT IF SUCCESSFUL AND ROUTE FORWARD
      setState(() {
        _appDisplayMessage = "";
      });
      
      // The Navigator pushes the new Dashboard onto the screen view stack!
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => StudentDashboardPage(profileData: activeStudent),
        ),
      );
    } else {
      // Update screen alert parameters inline if validation evaluates false
      setState(() {
        _appDisplayMessage = "❌ Validation Failed!\nCheck parameters and ensure email ends in .ke";
      });
    }
  }

 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber, // Kept your Week 1 color style!
      appBar: AppBar(
        title: const Text('Week 2: Student Registration Portal'),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Input 1: Full Name Field
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: "Full Student Name",
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            // Input 2: Email Field
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: "Email Address (...@domain.ke)",
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            // Input 3: Registration ID Field
            TextField(
              controller: _idController,
              decoration: const InputDecoration(
                labelText: "Registration Number",
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 32),
            // The Action Button
            ElevatedButton(
              onPressed: _clickRegisterButton,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
              ),
              child: const Text("REGISTER STUDENT", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 40),
            // Display Results Screen Card Block
            Text(
              _appDisplayMessage,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }
}
