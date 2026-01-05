import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:scholar_alert_app/services/firebase_service.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _cgpaController = TextEditingController();
  final _facultyController = TextEditingController();
  final _yearController = TextEditingController();
  
  final FirebaseService _firebaseService = FirebaseService();
  bool _isInitialLoad = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile'), backgroundColor: Colors.purple),
      body: StreamBuilder<DocumentSnapshot>(
        stream: _firebaseService.getUserData(),
        builder: (context, snapshot) {
          if (snapshot.hasData && snapshot.data!.exists && _isInitialLoad) {
            final data = snapshot.data!.data() as Map<String, dynamic>;
            _nameController.text = data['name'] ?? '';
            _phoneController.text = data['phone'] ?? '';
            _cgpaController.text = data['cgpa'] ?? '';
            _facultyController.text = data['faculty'] ?? '';
            _yearController.text = data['year'] ?? '';
            _isInitialLoad = false;
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  _buildTextField(_nameController, 'Full Name', Icons.person),
                  const SizedBox(height: 16),
                  _buildTextField(_phoneController, 'Phone Number', Icons.phone),
                  const SizedBox(height: 16),
                  _buildTextField(_facultyController, 'Faculty', Icons.school),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(child: _buildTextField(_yearController, 'Year of Study', Icons.calendar_today)),
                      const SizedBox(width: 16),
                      Expanded(child: _buildTextField(_cgpaController, 'CGPA', Icons.grade, keyboardType: TextInputType.number)),
                    ],
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          await _firebaseService.updateProfile({
                            'name': _nameController.text.trim(),
                            'phone': _phoneController.text.trim(),
                            'cgpa': _cgpaController.text.trim(),
                            'faculty': _facultyController.text.trim(),
                            'year': _yearController.text.trim(),
                          });
                          if (mounted) {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Profile Updated Successfully')),
                            );
                          }
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Save Changes', style: TextStyle(color: Colors.white, fontSize: 16)),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon, {TextInputType? keyboardType}) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.purple),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.grey.shade50,
      ),
      validator: (v) => v!.isEmpty ? 'This field is required' : null,
    );
  }
}
