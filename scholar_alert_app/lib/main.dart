import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:scholar_alert_app/models/scholarship_model.dart';
import 'package:scholar_alert_app/models/application_model.dart';
import 'Layout/splash_screen.dart';
import 'Layout/login_screen.dart';
import 'Layout/signup_screen.dart';
import 'Layout/home_screen.dart';
import 'Layout/profile_screen.dart';
import 'Layout/application_form_screen.dart';
import 'Layout/scholarship_details_screen.dart';
import 'Layout/edit_application_screen.dart';
import 'Layout/document_vault_screen.dart';
import 'Layout/statistics_screen.dart';
import 'Layout/edit_profile_screen.dart';
import 'services/firebase_service.dart';
import 'styles/app_styles.dart';
import 'data/scholarship_data.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  
  final FirebaseService firebaseService = FirebaseService();
  await firebaseService.seedScholarships(scholarshipsData);

  runApp(const ScholarAlertApp());
}

class ScholarAlertApp extends StatelessWidget {
  const ScholarAlertApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ScholarAlert',
      debugShowCheckedModeBanner: false,
      theme: AppStyles.theme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/main': (context) => const MainScreen(),
        '/vault': (context) => const DocumentVaultScreen(),
        '/edit_profile': (context) => const EditProfileScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/apply') {
          final args = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (context) => ApplicationFormScreen(
              scholarship: args['scholarship'],
              onSubmit: args['onSubmit'],
            ),
          );
        }
        if (settings.name == '/details') {
          final args = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (context) => ScholarshipDetailsScreen(
              scholarship: args['scholarship'],
              onSubmit: args['onSubmit'],
            ),
          );
        }
        if (settings.name == '/edit_application') {
          final application = settings.arguments as Application;
          return MaterialPageRoute(
            builder: (context) => EditApplicationScreen(application: application),
          );
        }
        if (settings.name == '/statistics') {
          final apps = settings.arguments as List<Application>;
          return MaterialPageRoute(
            builder: (context) => StatisticsScreen(applications: apps),
          );
        }
        return null;
      },
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final FirebaseService _firebaseService = FirebaseService();

  void _toggleSavedStatus(Scholarship scholarship) {
    setState(() {
      scholarship.isSaved = !scholarship.isSaved;
    });
  }

  void _submitApplication(Scholarship scholarship) async {
    await _firebaseService.addApplication(scholarship, {}); 
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Application>>(
      stream: _firebaseService.getApplications(),
      builder: (context, appSnapshot) {
        final applications = appSnapshot.data ?? [];
        
        return StreamBuilder<List<Scholarship>>(
          stream: _firebaseService.getScholarships(),
          builder: (context, scholarshipSnapshot) {
            final scholarships = scholarshipSnapshot.data ?? [];

            final List<Widget> screens = [
              HomeScreen(
                scholarships: scholarships, 
                onToggleSaved: _toggleSavedStatus, 
                onSubmit: _submitApplication
              ),
              _buildApplicationsTab(applications),
              const DocumentVaultScreen(),
              ProfileScreen(applications: applications),
            ];

            return Scaffold(
              body: IndexedStack(index: _currentIndex, children: screens),
              bottomNavigationBar: BottomNavigationBar(
                currentIndex: _currentIndex,
                onTap: (index) => setState(() => _currentIndex = index),
                selectedItemColor: Colors.purple,
                unselectedItemColor: Colors.grey,
                type: BottomNavigationBarType.fixed,
                items: const [
                  BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                  BottomNavigationBarItem(icon: Icon(Icons.assignment), label: 'Applications'),
                  BottomNavigationBarItem(icon: Icon(Icons.folder), label: 'Vault'),
                  BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
                ],
              ),
            );
          }
        );
      }
    );
  }

  Widget _buildApplicationsTab(List<Application> applications) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Applications'), backgroundColor: Colors.purple),
      backgroundColor: const Color(0xFFF3E5F5),
      body: applications.isEmpty 
        ? const Center(child: Text('No applications yet.'))
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: applications.length,
            itemBuilder: (context, index) => ApplicationStatusCard(
              application: applications[index],
              onDelete: () => _firebaseService.deleteApplication(applications[index].id!),
            ),
          ),
    );
  }
}
