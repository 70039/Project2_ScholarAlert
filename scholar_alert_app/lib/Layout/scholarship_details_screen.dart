import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:scholar_alert_app/models/scholarship_model.dart';

class ScholarshipDetailsScreen extends StatelessWidget {
  final Scholarship scholarship;
  final Function(Scholarship) onSubmit;

  const ScholarshipDetailsScreen({
    super.key,
    required this.scholarship,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    bool isApplicationOpen = DateTime.now().isBefore(scholarship.deadline);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Details'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFB39DDB), Color(0xFF8E24AA)],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              scholarship.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              scholarship.category,
              style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 16),
            _buildInfoCard(Icons.calendar_today, 'Deadline', DateFormat('dd MMMM yyyy').format(scholarship.deadline)),
            _buildInfoCard(Icons.attach_money, 'Funding', scholarship.funding),
            const SizedBox(height: 24),
            const Text('Description', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(scholarship.description, style: const TextStyle(fontSize: 16, height: 1.5)),
            const SizedBox(height: 24),
            const Text('Eligibility', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...scholarship.eligibility.map((e) => Padding(
                  padding: const EdgeInsets.only(bottom: 4.0),
                  child: Text('• $e', style: const TextStyle(fontSize: 16)),
                )),
            const SizedBox(height: 24),
            const Text('Requirements', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...scholarship.requirements.map((r) => Padding(
                  padding: const EdgeInsets.only(bottom: 4.0),
                  child: Text('• $r', style: const TextStyle(fontSize: 16)),
                )),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isApplicationOpen
                    ? () => Navigator.pushNamed(context, '/apply', arguments: {'scholarship': scholarship, 'onSubmit': onSubmit})
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isApplicationOpen ? Colors.deepPurple : Colors.grey,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  isApplicationOpen ? 'Apply Now' : 'Application Closed',
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.purple),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            ],
          ),
        ],
      ),
    );
  }
}
