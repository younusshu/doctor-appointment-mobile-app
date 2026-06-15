import 'package:flutter/material.dart';

// --- ১. ডাক্তারদের তথ্যের মডেল ---
class Doctor {
  final String name;
  final String specialty;
  final String image;
  final double rating;
  final String phone;
  final String about;
  final String qualifications;

  Doctor({
    required this.name,
    required this.specialty,
    required this.image,
    required this.rating,
    required this.phone,
    required this.about,
    required this.qualifications,
  });
}

// --- ২. ক্যাটাগরির তথ্যের মডেল ---
class Category {
  final String name;
  final IconData icon;
  final Color color;

  Category({required this.name, required this.icon, required this.color});
}

// --- ৩. অ্যাপয়েন্টমেন্ট/বুকিং এর মডেল ---
class Appointment {
  final String doctorName;
  final String patientName;
  final String date;
  final String time;
  final String phone;

  Appointment({
    required this.doctorName,
    required this.patientName,
    required this.date,
    required this.time,
    required this.phone,
  });
}

// --- ৪. গ্লোবাল বুকিং লিস্ট ---
List<Appointment> allBookings = [];

// --- ৫. ক্যাটাগরি লিস্ট (আপডেট করা - মোট ১২টি) ---
List<Category> categories = [
  Category(name: "Heart", icon: Icons.favorite, color: Colors.redAccent),
  Category(name: "Kidney", icon: Icons.water_drop, color: Colors.blueAccent),
  Category(name: "Brain", icon: Icons.psychology, color: Colors.orangeAccent),
  Category(name: "Stomach", icon: Icons.local_dining, color: Colors.green),
  Category(name: "Eye", icon: Icons.visibility, color: Colors.purpleAccent),
  Category(name: "Dental", icon: Icons.medical_services, color: Colors.teal),

  // নতুন ৬টি ক্যাটাগরি
  Category(name: 'Bone', icon: Icons.personal_injury, color: Colors.brown),
  Category(name: 'Skin', icon: Icons.spa, color: Colors.pinkAccent),
  Category(name: 'Child', icon: Icons.child_care, color: Colors.amber.shade700),
  Category(name: 'Women', icon: Icons.woman, color: Colors.purple),
  Category(name: 'ENT', icon: Icons.hearing, color: Colors.teal.shade700),
  Category(name: 'Lungs', icon: Icons.air, color: Colors.lightBlue),
];

// --- ৬. ডাক্তারদের লিস্ট (আপডেট করা) ---
List<Doctor> allDoctors = [
  // ---------------- HEART SPECIALISTS ----------------
  Doctor(
    name: "Dr. Sarah Ahmed",
    specialty: "Heart",
    rating: 4.9,
    phone: "01711000001",
    image:
        "https://images.unsplash.com/photo-1559839734-2b71ea197ec2?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, FCPS (Cardiology)",
    about:
        "Senior Consultant at Square Hospital. Researching hypertension recovery.",
  ),
  Doctor(
    name: "Dr. Rafiqul Islam",
    specialty: "Heart",
    rating: 4.5,
    phone: "01711000002",
    image:
        "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, D-Card (London)",
    about: "Interventional Cardiologist specialized in Angiogram procedures.",
  ),
  Doctor(
    name: "Dr. M. A. Kashem",
    specialty: "Heart",
    rating: 4.7,
    phone: "01711000003",
    image:
        "https://images.unsplash.com/photo-1537368910025-700350fe46c7?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, Ph.D. (Cardio)",
    about:
        "Professor of Cardiology. Expert in treating complex heart diseases.",
  ),
  Doctor(
    name: "Dr. Maliha Parvin",
    specialty: "Heart",
    rating: 4.8,
    phone: "01711000004",
    image:
        "https://images.unsplash.com/photo-1594824476967-48c8b964273f?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, MS (Surgery)",
    about: "Specialist in Pediatric Cardiology and heart surgery for children.",
  ),

  // ---------------- KIDNEY SPECIALISTS ----------------
  Doctor(
    name: "Dr. Abdur Rahman",
    specialty: "Kidney",
    rating: 4.9,
    phone: "01811000001",
    image:
        "https://images.unsplash.com/photo-1622253692010-333f2da6031d?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, FCPS (Nephrology)",
    about:
        "Chief Consultant at Kidney Foundation. Expert in Kidney Transplantation.",
  ),
  Doctor(
    name: "Dr. Nusrat Jahan",
    specialty: "Kidney",
    rating: 4.6,
    phone: "01811000002",
    image:
        "https://images.unsplash.com/photo-1651008325506-71d345a92549?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, MD (Nephrology)",
    about:
        "Focuses on Dialysis management and Chronic Kidney Disease prevention.",
  ),
  Doctor(
    name: "Dr. Sayedul Islam",
    specialty: "Kidney",
    rating: 4.7,
    phone: "01811000003",
    image:
        "https://images.unsplash.com/photo-1612531386530-97286d238ace?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, MRCP (UK)",
    about: "Urologist and Nephrologist. Expert in treating kidney stones.",
  ),
  Doctor(
    name: "Dr. Farzana Akter",
    specialty: "Kidney",
    rating: 4.5,
    phone: "01811000004",
    image:
        "https://images.unsplash.com/photo-1527613426441-4da17471b66d?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, MS (Urology)",
    about: "Specializes in urinary tract infections and kidney health.",
  ),

  // ---------------- BRAIN / NEUROSCIENCE ----------------
  Doctor(
    name: "Dr. Quazi Deen",
    specialty: "Brain",
    rating: 5.0,
    phone: "01911000001",
    image:
        "https://images.unsplash.com/photo-1582750433449-648ed127bb54?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, FCPS (Neurology)",
    about: "Renowned Neurologist. Expert in Stroke and Paralysis treatment.",
  ),
  Doctor(
    name: "Dr. Rumana Dowla",
    specialty: "Brain",
    rating: 4.8,
    phone: "01911000002",
    image:
        "https://images.unsplash.com/photo-1551836022-d5d88e9218df?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, Ph.D.",
    about: "Researcher in Parkinson's disease and memory loss disorders.",
  ),
  Doctor(
    name: "Dr. Sazzad Hossain",
    specialty: "Brain",
    rating: 4.7,
    phone: "01911000003",
    image:
        "https://images.unsplash.com/photo-1537368910025-700350fe46c7?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, MS (Neurosurgery)",
    about: "Senior Neurosurgeon capable of performing complex brain surgeries.",
  ),
  Doctor(
    name: "Dr. Anisul Haque",
    specialty: "Brain",
    rating: 4.6,
    phone: "01911000004",
    image:
        "https://images.unsplash.com/photo-1533227268875-f6c4df99116a?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, FRCP (Edin)",
    about: "Specialist in Migraine, Headache, and Nerve related problems.",
  ),

  // ---------------- STOMACH / GASTROLOGY ----------------
  Doctor(
    name: "Dr. Mahmud Hasan",
    specialty: "Stomach",
    rating: 4.9,
    phone: "01611000001",
    image:
        "https://images.unsplash.com/photo-1580281658223-a009fd6952bd?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, FCPS (Gastro)",
    about: "Expert in Liver diseases and digestive system disorders.",
  ),
  Doctor(
    name: "Dr. Fawzia Hossain",
    specialty: "Stomach",
    rating: 4.7,
    phone: "01611000002",
    image:
        "https://images.unsplash.com/photo-1614608682850-e0d6ed316d47?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, MD (Gastro)",
    about: "Specialist in Endoscopy and Colonoscopy procedures.",
  ),
  Doctor(
    name: "Dr. Tariqul Islam",
    specialty: "Stomach",
    rating: 4.6,
    phone: "01611000003",
    image:
        "https://images.unsplash.com/photo-1622902046580-2b47f47f5471?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, FCPS (Medicine)",
    about: "Treats Gastric, Ulcer, and IBS effectively.",
  ),
  Doctor(
    name: "Dr. Salma Khatun",
    specialty: "Stomach",
    rating: 4.8,
    phone: "01611000004",
    image:
        "https://images.unsplash.com/photo-1594824476967-48c8b964273f?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, MS (Pediatric)",
    about: "Specializes in stomach and liver problems in children.",
  ),

  // ---------------- EYE SPECIALISTS ----------------
  Doctor(
    name: "Dr. Niaz Morshed",
    specialty: "Eye",
    rating: 4.8,
    phone: "01511000001",
    image:
        "https://images.unsplash.com/photo-1537368910025-700350fe46c7?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, DO, FCPS",
    about: "Glaucoma and Cataract Surgeon. Senior Consultant.",
  ),
  Doctor(
    name: "Dr. Farhana Yasmin",
    specialty: "Eye",
    rating: 4.7,
    phone: "01511000002",
    image:
        "https://images.unsplash.com/photo-1551836022-d5d88e9218df?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, MS (Eye)",
    about: "Retina Specialist. Expert in diabetic eye care.",
  ),
  Doctor(
    name: "Dr. Tanvir Hasan",
    specialty: "Eye",
    rating: 4.5,
    phone: "01511000003",
    image:
        "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, Ph.D.",
    about: "Cornea Specialist. Performs corneal transplant surgeries.",
  ),
  Doctor(
    name: "Dr. Sadia Afroz",
    specialty: "Eye",
    rating: 4.6,
    phone: "01511000004",
    image:
        "https://images.unsplash.com/photo-1651008325506-71d345a92549?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, FCPS",
    about: "Specialist in Lasik Surgery for vision correction.",
  ),

  // ---------------- DENTAL SPECIALISTS ----------------
  Doctor(
    name: "Dr. Arup Ratan",
    specialty: "Dental",
    rating: 4.9,
    phone: "01311000001",
    image:
        "https://images.unsplash.com/photo-1537368910025-700350fe46c7?auto=format&fit=crop&w=300&q=80",
    qualifications: "BDS, DDS (USA)",
    about: "Implantologist. Expert in Dental Implants.",
  ),
  Doctor(
    name: "Dr. Lamia Rahman",
    specialty: "Dental",
    rating: 4.8,
    phone: "01311000002",
    image:
        "https://images.unsplash.com/photo-1559839734-2b71ea197ec2?auto=format&fit=crop&w=300&q=80",
    qualifications: "BDS, FCPS",
    about: "Orthodontist. Famous for Braces and aligning teeth.",
  ),
  Doctor(
    name: "Dr. Sohel Arman",
    specialty: "Dental",
    rating: 4.5,
    phone: "01311000003",
    image:
        "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?auto=format&fit=crop&w=300&q=80",
    qualifications: "BDS, MS",
    about: "Oral Surgeon. Specialist in painless tooth extraction.",
  ),
  Doctor(
    name: "Dr. Farhan Ishraq",
    specialty: "Dental",
    rating: 4.6,
    phone: "01311000004",
    image:
        "https://images.unsplash.com/photo-1612531386530-97286d238ace?auto=format&fit=crop&w=300&q=80",
    qualifications: "BDS, PGT",
    about: "Cosmetic Dentist. Expert in teeth whitening.",
  ),

  // ---------------- BONE (ORTHOPEDICS) NEW ----------------
  Doctor(
    name: "Dr. Tarek Hossain",
    specialty: "Bone",
    rating: 4.8,
    phone: "01722000001",
    image:
        "https://images.unsplash.com/photo-1622253692010-333f2da6031d?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, MS (Ortho)",
    about: "Specialist in joint replacement and trauma surgery.",
  ),

  // ---------------- SKIN (DERMATOLOGY) NEW ----------------
  Doctor(
    name: "Dr. Ritu Parna",
    specialty: "Skin",
    rating: 4.9,
    phone: "01822000001",
    image:
        "https://images.unsplash.com/photo-1594824476967-48c8b964273f?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, DDV, FCPS",
    about: "Aesthetic Dermatologist. Expert in acne and hair fall treatments.",
  ),

  // ---------------- CHILD (PEDIATRICS) NEW ----------------
  Doctor(
    name: "Dr. Shafiqur Rahman",
    specialty: "Child",
    rating: 4.7,
    phone: "01922000001",
    image:
        "https://images.unsplash.com/photo-1537368910025-700350fe46c7?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, DCH, FCPS",
    about: "Pediatrician with 15 years of experience in newborn care.",
  ),

  // ---------------- WOMEN (GYNECOLOGY) NEW ----------------
  Doctor(
    name: "Dr. Sharmin Akter",
    specialty: "Women",
    rating: 4.9,
    phone: "01622000001",
    image:
        "https://images.unsplash.com/photo-1551836022-d5d88e9218df?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, FCPS (Obs & Gynae)",
    about: "Senior Consultant for high-risk pregnancies and infertility.",
  ),

  // ---------------- ENT (EAR, NOSE, THROAT) NEW ----------------
  Doctor(
    name: "Dr. Kamal Uddin",
    specialty: "ENT",
    rating: 4.6,
    phone: "01522000001",
    image:
        "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, DLO, MS",
    about: "Specialist in tonsil, sinus, and hearing problems.",
  ),

  // ---------------- LUNGS (PULMONOLOGY) NEW ----------------
  Doctor(
    name: "Dr. Hasan Mahmud",
    specialty: "Lungs",
    rating: 4.8,
    phone: "01322000001",
    image:
        "https://images.unsplash.com/photo-1614608682850-e0d6ed316d47?auto=format&fit=crop&w=300&q=80",
    qualifications: "MBBS, MD (Chest)",
    about: "Expert in Asthma, COPD, and respiratory allergies.",
  ),
];
