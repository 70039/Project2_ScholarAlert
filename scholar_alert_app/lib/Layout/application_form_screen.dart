import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:scholar_alert_app/models/scholarship_model.dart';
import 'package:scholar_alert_app/widgets/common_header.dart';

class ApplicationFormScreen extends StatefulWidget {
  final Scholarship scholarship;
  final Function(Scholarship) onSubmit;

  const ApplicationFormScreen({super.key, required this.scholarship, required this.onSubmit});

  @override
  State<ApplicationFormScreen> createState() => _ApplicationFormScreenState();
}

class _ApplicationFormScreenState extends State<ApplicationFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final ImagePicker _imagePicker = ImagePicker();
  
  // To store selected file names
  final Map<String, String?> _selectedFiles = {
    'Transcript': null,
    'IC': null,
    'Supporting': null,
  };

  Future<void> _pickFile(String type) async {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.picture_as_pdf, color: Colors.red),
              title: const Text('Pick Document (PDF)'),
              onTap: () async {
                Navigator.pop(context);
                FilePickerResult? result = await FilePicker.platform.pickFiles(
                  type: FileType.custom,
                  allowedExtensions: ['pdf', 'doc', 'docx'],
                );
                if (result != null) {
                  setState(() => _selectedFiles[type] = result.files.first.name);
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library, color: Colors.green),
              title: const Text('Pick from Gallery'),
              onTap: () async {
                Navigator.pop(context);
                final XFile? image = await _imagePicker.pickImage(source: ImageSource.gallery);
                if (image != null) {
                  setState(() => _selectedFiles[type] = image.name);
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonHeader(showLogout: false),
      backgroundColor: const Color(0xFFF3E5F5),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Apply for ${widget.scholarship.title}', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 24),
                _buildTextFormField(label: 'Full Name', validator: (v) => v!.isEmpty ? 'Please enter your full name' : null),
                _buildTextFormField(label: 'Email Address', keyboardType: TextInputType.emailAddress, validator: (v) => v!.isEmpty ? 'Please enter your email' : null),
                _buildTextFormField(label: 'Matric Number', validator: (v) => v!.isEmpty ? 'Please enter your matric number' : null),
                _buildTextFormField(label: 'CGPA', keyboardType: const TextInputType.numberWithOptions(decimal: true), validator: (v) => v!.isEmpty ? 'Enter CGPA' : null),
                _buildTextFormField(label: 'Reason for Applying', maxLines: 4, validator: (v) => v!.isEmpty ? 'Please provide a reason' : null),
                const SizedBox(height: 24),
                Text('Upload Documents', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                _buildUploadButton(
                  label: _selectedFiles['Transcript'] ?? 'Upload Transcript', 
                  hasFile: _selectedFiles['Transcript'] != null,
                  onPressed: () => _pickFile('Transcript')
                ),
                _buildUploadButton(
                  label: _selectedFiles['IC'] ?? 'Upload Copy of IC', 
                  hasFile: _selectedFiles['IC'] != null,
                  onPressed: () => _pickFile('IC')
                ),
                _buildUploadButton(
                  label: _selectedFiles['Supporting'] ?? 'Upload Supporting Documents', 
                  hasFile: _selectedFiles['Supporting'] != null,
                  onPressed: () => _pickFile('Supporting')
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState?.validate() ?? false) {
                        widget.onSubmit(widget.scholarship);
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Application Submitted!')));
                        Navigator.pop(context);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Submit Application', style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextFormField({required String label, int? maxLines, TextInputType? keyboardType, String? Function(String?)? validator}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        maxLines: maxLines ?? 1,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.grey.shade50,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        ),
        validator: validator,
      ),
    );
  }

  Widget _buildUploadButton({required String label, required bool hasFile, required VoidCallback onPressed}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(hasFile ? Icons.check_circle : Icons.upload_file, color: hasFile ? Colors.green : Colors.purple),
        label: Text(
          label, 
          style: TextStyle(color: hasFile ? Colors.green : Colors.purple, fontWeight: hasFile ? FontWeight.bold : FontWeight.normal),
          overflow: TextOverflow.ellipsis,
        ),
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(double.infinity, 50),
          side: BorderSide(color: hasFile ? Colors.green : Colors.purple),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}
