import '../models/scholarship_model.dart';

final List<Scholarship> scholarshipsData = [
  Scholarship(
    title: 'AL-FALAH STUDENTSHIP',
    category: 'Asnaf Fund',
    description: 'Studentship for outstanding Muslim students in academics with a CGPA of 3.5 and above.',
    deadline: DateTime(2025, 12, 31),
    funding: 'Based on criteria',
    eligibility: [
      'Muslim students who have obtained a result of 3.5 and above for 3 consecutive semesters',
    ],
    requirements: [
      'Transcript for 3 consecutive semesters',
      'Islamic Certificate',
      'Application form',
      'Copy of IC',
    ],
  ),
  Scholarship(
    title: 'AL-ISLAH STUDENTSHIP',
    category: 'Asnaf Fund',
    description: 'Studentship for Muslim students from low-income families (RM3000 and below) with excellent results (3.00 and above) for 2 consecutive semesters.',
    deadline: DateTime(2025, 12, 31),
    funding: 'Based on criteria',
    eligibility: [
      'Muslim students from families with income RM3000 and below.',
      'Obtained excellent results (3.00 and above) for 2 consecutive semesters.'
    ],
    requirements: [
      'Latest 2-semester transcript',
      'Copy of identity card',
      'Application form',
    ],
  ),
  Scholarship(
    title: 'AL-AMIN STUDENTSHIP',
    category: 'Asnaf Fund',
    description: 'For Muslim students from families with an income of RM2000 or less.',
    deadline: DateTime(2025, 12, 31),
    funding: 'Based on criteria',
    eligibility: [
      'Muslim students from families with income RM2000 and below.'
    ],
    requirements: [
      'Application form',
      'Copy of identity card',
    ],
  ),
  Scholarship(
    title: 'MUAALAF STUDENTSHIP',
    category: 'Asnaf Fund',
    description: 'Special studentship for new Muslim converts at UMT.',
    deadline: DateTime(2025, 12, 31),
    funding: 'RM1,000 (First time) / RM700 (Subsequent)',
    eligibility: [
      'UMT students who are recent converts to Islam (either during their studies or within 3 years prior).',
      'First-time recipients will receive RM1,000.',
      'Subsequent applications are eligible for RM700.'
    ],
    requirements: [
      'Muaalaf Certificate',
      'Declaration letter of not receiving other financial aid',
      'Application form'
    ],
  ),
  Scholarship(
    title: 'DEATH BENEFIT',
    category: 'Student Fund',
    description: 'Financial contribution for the death of a student, immediate family member (parent/guardian, spouse/child), or sibling.',
    deadline: DateTime(2025, 12, 31),
    funding: 'Varies',
    eligibility: [
      'Student',
      'Immediate family (parent/guardian, spouse, child)',
      'Sibling'
    ],
    requirements: [
      'Application Form',
      'Proof of relation',
      'Death Certificate'
    ],
  ),
  Scholarship(
    title: 'HEALTH PROBLEM AID',
    category: 'Student Fund',
    description: 'Immediate assistance to students who are sick or involved in accidents, both in the hospital and at home.',
    deadline: DateTime(2025, 12, 31),
    funding: 'Varies',
    eligibility: [
      'Students with health problems before enrolling at UMT.',
      'Students with health problems during the semester at UMT.'
    ],
    requirements: [
      'Application Form',
      'Medical Report'
    ],
  ),
  Scholarship(
    title: 'TRAGEDY/DISASTER AID',
    category: 'Student Fund',
    description: 'Assistance for students affected by natural disasters, house fires, theft, and other incidents involving student needs only.',
    deadline: DateTime(2025, 12, 31),
    funding: 'Varies',
    eligibility: [
      'Students affected by a disaster or tragedy.'
    ],
    requirements: [
      'Application Form',
      'Police report or other relevant documents'
    ],
  ),
  Scholarship(
    title: 'SPONSORSHIP AID',
    category: 'Student Fund',
    description: 'For students who do not receive any aid/loan from any party and are facing financial problems for their studies.',
    deadline: DateTime(2025, 12, 31),
    funding: 'Varies',
    eligibility: [
      'Students not receiving other sponsorships/loans.',
      'Facing financial difficulties for studies.'
    ],
    requirements: [
      'Application form',
      'University offer letter',
    ],
  ),
  Scholarship(
    title: 'COST OF LIVING AID',
    category: 'Student Fund',
    description: 'For students who already have a scholarship/loan but are still facing critical financial problems.',
    deadline: DateTime(2025, 12, 31),
    funding: 'Varies',
    eligibility: [
      'Students currently receiving a scholarship or loan.',
      'Facing critical financial difficulties.'
    ],
    requirements: [
      'Application Form',
      'Proof of existing scholarship/loan',
      'Proof of financial difficulty'
    ],
  ),
  Scholarship(
    title: 'SPECIAL CASE AID',
    category: 'Student Fund',
    description: 'For any student financial cases not listed in the other categories.',
    deadline: DateTime(2025, 12, 31),
    funding: 'Varies',
    eligibility: [
      'Students with unique financial hardship not covered by other aid.'
    ],
    requirements: [
      'Application Form',
      'Supporting documents explaining the special case.'
    ],
  ),
];
