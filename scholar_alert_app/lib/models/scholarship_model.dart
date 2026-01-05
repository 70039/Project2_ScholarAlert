class Scholarship {
  final String title;
  final String category;
  final String description;
  final DateTime deadline;
  final String funding;
  final List<String> eligibility;
  final List<String> requirements;
  bool isSaved;

  Scholarship({
    required this.title,
    required this.category,
    required this.description,
    required this.deadline,
    required this.funding,
    required this.eligibility,
    required this.requirements,
    this.isSaved = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category,
      'description': description,
      'deadline': deadline,
      'funding': funding,
      'eligibility': eligibility,
      'requirements': requirements,
    };
  }
}
