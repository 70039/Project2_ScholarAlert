import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:scholar_alert_app/models/application_model.dart';
import 'package:scholar_alert_app/services/firebase_service.dart';
import 'package:scholar_alert_app/widgets/common_header.dart';

class ProfileScreen extends StatelessWidget {
  final List<Application> applications;
  final FirebaseService _firebaseService = FirebaseService();

  ProfileScreen({super.key, required this.applications});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonHeader(),
      backgroundColor: const Color(0xFFF3E5F5),
      body: StreamBuilder<DocumentSnapshot>(
        stream: _firebaseService.getUserData(),
        builder: (context, userSnapshot) {
          Map<String, dynamic>? userData;
          if (userSnapshot.hasData && userSnapshot.data!.exists) {
            userData = userSnapshot.data!.data() as Map<String, dynamic>;
          }

          return LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16.0),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 800),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildProfileInfo(context, userData),
                        const SizedBox(height: 24),
                        _buildSectionTitle('My Applications'),
                        const SizedBox(height: 16),
                        _buildApplicationStatus(context),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildSectionTitle('Statistics'),
                            TextButton(
                              onPressed: () => Navigator.pushNamed(context, '/statistics', arguments: applications),
                              child: const Text('View Insights'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _buildStatisticsSummary(context),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildProfileInfo(BuildContext context, Map<String, dynamic>? userData) {
    final name = userData?['name'] ?? 'Loading...';
    final matric = userData?['matric'] ?? 'S00000';
    final email = userData?['email'] ?? 'Loading email...';
    final phone = userData?['phone'] ?? '000-0000000';
    final faculty = userData?['faculty'] ?? 'Faculty not set';
    final year = userData?['year'] ?? 'Year not set';
    final cgpa = userData?['cgpa'] ?? '0.00';

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.person_outline, size: 40, color: Colors.purple),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name, 
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(matric, style: const TextStyle(color: Colors.grey)),
                  ],
                ),
              )
            ],
          ),
          const Divider(height: 32),
          _buildInfoRow(Icons.email_outlined, email),
          _buildInfoRow(Icons.phone_outlined, phone),
          _buildInfoRow(Icons.school_outlined, faculty),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildStatsCard('Year', year, Colors.blue.shade50),
              const SizedBox(width: 12),
              _buildStatsCard('CGPA', cgpa, Colors.green.shade50),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => Navigator.pushNamed(context, '/edit_profile'),
              icon: const Icon(Icons.edit, color: Colors.white, size: 18),
              label: const Text('Edit Profile', style: TextStyle(color: Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => Navigator.pushNamed(context, '/vault'),
              icon: const Icon(Icons.folder_shared, size: 18),
              label: const Text('Document Vault'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.purple,
                side: const BorderSide(color: Colors.purple),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey.shade600, size: 20),
          const SizedBox(width: 16),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 14), overflow: TextOverflow.visible)),
        ],
      ),
    );
  }

  Widget _buildStatsCard(String title, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(title, style: const TextStyle(color: Colors.black54, fontSize: 11)),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold));
  }

  Widget _buildApplicationStatus(BuildContext context) {
    if (applications.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
        child: const Center(child: Text('No applications submitted yet.')),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: applications.length,
      itemBuilder: (context, index) {
        final application = applications[index];
        return ApplicationStatusCard(
          application: application,
          onDelete: () => _firebaseService.deleteApplication(application.id!),
        );
      },
    );
  }

  Widget _buildStatisticsSummary(BuildContext context) {
    int pending = applications.where((a) => a.status == ApplicationStatus.Pending).length;
    int approved = applications.where((a) => a.status == ApplicationStatus.Approved).length;
    int rejected = applications.where((a) => a.status == ApplicationStatus.Rejected).length;

    return InkWell(
      onTap: () => Navigator.pushNamed(context, '/statistics', arguments: applications),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildStatItem(pending.toString(), 'Pending', Colors.orange),
            _buildStatItem(approved.toString(), 'Approved', Colors.green),
            _buildStatItem(rejected.toString(), 'Rejected', Colors.red),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String count, String label, Color color) {
    return Column(
      children: [
        Text(count, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 11)),
      ],
    );
  }
}

class ApplicationStatusCard extends StatelessWidget {
  final Application application;
  final VoidCallback onDelete;

  const ApplicationStatusCard({super.key, required this.application, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  application.scholarship.title, 
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              _getStatusChip(application.status),
            ],
          ),
          const SizedBox(height: 8),
          Text('Date: ${DateFormat('dd MMM yyyy').format(application.applicationDate)}', style: const TextStyle(color: Colors.grey)),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton.icon(
                onPressed: () => _showDeleteDialog(context),
                icon: const Icon(Icons.delete_outline, size: 16, color: Colors.red),
                label: const Text('Withdraw', style: TextStyle(color: Colors.red, fontSize: 13)),
                style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(50, 30)),
              ),
              const SizedBox(width: 8),
              TextButton.icon(
                onPressed: () => Navigator.pushNamed(context, '/edit_application', arguments: application),
                icon: const Icon(Icons.edit, size: 16),
                label: const Text('Edit', style: TextStyle(fontSize: 13)),
                style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(50, 30)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Withdraw'),
        content: const Text('Withdraw this application?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              onDelete();
              Navigator.pop(context);
            },
            child: const Text('Confirm', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Widget _getStatusChip(ApplicationStatus status) {
    Color color;
    switch (status) {
      case ApplicationStatus.Pending: color = Colors.orange; break;
      case ApplicationStatus.Approved: color = Colors.green; break;
      case ApplicationStatus.Rejected: color = Colors.red; break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color, width: 0.5),
      ),
      child: Text(
        status.toString().split('.').last,
        style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold),
      ),
    );
  }
}
