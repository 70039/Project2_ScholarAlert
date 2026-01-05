import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:scholar_alert_app/models/scholarship_model.dart';

class ScholarshipCard extends StatelessWidget {
  final Scholarship scholarship;
  final Function(Scholarship) onToggleSaved;
  final Function(Scholarship) onSubmit;

  const ScholarshipCard({
    super.key,
    required this.scholarship,
    required this.onToggleSaved,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    bool isApplicationOpen = DateTime.now().isBefore(scholarship.deadline);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(
            context,
            '/details',
            arguments: {'scholarship': scholarship, 'onSubmit': onSubmit},
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat('dd MMMM yyyy').format(scholarship.deadline),
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      scholarship.title,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      scholarship.isSaved ? Icons.bookmark : Icons.bookmark_border,
                      color: Colors.purple,
                    ),
                    onPressed: () => onToggleSaved(scholarship),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                scholarship.category,
                style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                scholarship.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 16),
              const Text(
                'Tap to see details',
                style: TextStyle(color: Colors.purple, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isApplicationOpen
                      ? () => Navigator.pushNamed(context, '/apply',
                          arguments: {'scholarship': scholarship, 'onSubmit': onSubmit})
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isApplicationOpen ? Colors.deepPurple : Colors.grey.shade300,
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(
                    isApplicationOpen ? 'Apply Now' : 'Application Closed',
                    style: TextStyle(
                        color: isApplicationOpen ? Colors.white : Colors.black54, fontSize: 18),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
