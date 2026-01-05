import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import '../models/application_model.dart';
import '../models/scholarship_model.dart';

class FirebaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // AUTH
  Future<UserCredential?> signUp(String email, String password, Map<String, dynamic> userData) async {
    try {
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      if (userCredential.user != null) {
        await _db.collection('users').doc(userCredential.user!.uid).set({
          'email': email,
          ...userData,
          'createdAt': FieldValue.serverTimestamp(),
        });
      }
      return userCredential;
    } catch (e) { rethrow; }
  }

  Future<UserCredential?> logIn(String email, String password) async => 
      await _auth.signInWithEmailAndPassword(email: email, password: password);

  Future<void> logOut() async => await _auth.signOut();

  // PROFILE
  Stream<DocumentSnapshot>? getUserData() {
    final user = _auth.currentUser;
    return user == null ? null : _db.collection('users').doc(user.uid).snapshots();
  }

  Future<void> updateProfile(Map<String, dynamic> data) async {
    final user = _auth.currentUser;
    if (user != null) await _db.collection('users').doc(user.uid).set(data, SetOptions(merge: true));
  }

  // SCHOLARSHIPS
  Stream<List<Scholarship>> getScholarships() {
    return _db.collection('scholarships').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return Scholarship(
          title: data['title'] ?? 'No Title',
          category: data['category'] ?? 'General',
          description: data['description'] ?? '',
          deadline: (data['deadline'] as Timestamp).toDate(),
          funding: data['funding'] ?? '',
          eligibility: List<String>.from(data['eligibility'] ?? []),
          requirements: List<String>.from(data['requirements'] ?? []),
        );
      }).toList();
    });
  }

  Future<void> seedScholarships(List<Scholarship> scholarships) async {
    final batch = _db.batch();
    for (var scholarship in scholarships) {
      // Sanitize the title to use as a document ID (replace '/' with '-')
      // Firestore IDs cannot contain '/' as it marks a subcollection path
      String docId = scholarship.title.replaceAll('/', '-');
      var docRef = _db.collection('scholarships').doc(docId);
      batch.set(docRef, scholarship.toMap());
    }
    await batch.commit();
  }

  // APPLICATIONS (CRUD)
  Future<void> addApplication(Scholarship scholarship, Map<String, dynamic> formData) async {
    final user = _auth.currentUser;
    if (user == null) return;
    await _db.collection('applications').add({
      'userId': user.uid,
      'scholarshipTitle': scholarship.title,
      'scholarshipCategory': scholarship.category,
      'applicationDate': FieldValue.serverTimestamp(),
      'status': 'Pending',
      'formData': formData,
    });
  }

  Stream<List<Application>> getApplications() {
    final user = _auth.currentUser;
    if (user == null) return Stream.value([]);
    return _db.collection('applications').where('userId', isEqualTo: user.uid).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return Application(
          id: doc.id,
          scholarship: Scholarship(
            title: data['scholarshipTitle'] ?? 'Unknown',
            category: data['scholarshipCategory'] ?? 'General',
            description: '', 
            deadline: DateTime.now(), 
            funding: '', 
            eligibility: [], 
            requirements: [],
          ),
          applicationDate: data['applicationDate'] != null ? (data['applicationDate'] as Timestamp).toDate() : DateTime.now(),
          status: _parseStatus(data['status']),
        );
      }).toList();
    });
  }

  Future<void> updateApplication(String id, Map<String, dynamic> data) async => 
      await _db.collection('applications').doc(id).update(data);

  Future<void> deleteApplication(String id) async => 
      await _db.collection('applications').doc(id).delete();

  // DOCUMENT VAULT (CRUD)
  Stream<List<Map<String, dynamic>>> getDocuments() {
    final user = _auth.currentUser;
    if (user == null) return Stream.value([]);
    return _db.collection('vault').where('userId', isEqualTo: user.uid).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => {'id': doc.id, ...doc.data()}).toList();
    });
  }

  Future<void> addDocument(String name) async {
    final user = _auth.currentUser;
    if (user != null) {
      await _db.collection('vault').add({
        'userId': user.uid,
        'name': name,
        'date': DateFormat('yyyy-MM-dd').format(DateTime.now()),
      });
    }
  }

  Future<void> deleteDocument(String id) async => await _db.collection('vault').doc(id).delete();

  ApplicationStatus _parseStatus(String? status) {
    if (status == 'Approved') return ApplicationStatus.Approved;
    if (status == 'Rejected') return ApplicationStatus.Rejected;
    return ApplicationStatus.Pending;
  }
}
