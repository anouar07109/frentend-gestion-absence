import 'package:flutter/material.dart';
import 'background_painter.dart';

class Student {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String className;
  final String status;
  final String profileImage;

  Student({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.className,
    required this.status,
    required this.profileImage,
  });
}

class StudentPage extends StatefulWidget {
  const StudentPage({super.key});

  @override
  State<StudentPage> createState() => _StudentPageState();
}

class _StudentPageState extends State<StudentPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  TextEditingController searchController = TextEditingController();
  String searchQuery = "";

  final List<Student> allStudents = [
    Student(
      id: '001',
      name: 'Ahmed Ben Ali',
      email: 'ahmed.ali@école.tn',
      phone: '+216 92 123 456',
      className: '3ème Année - A',
      status: 'Actif',
      profileImage: '👨‍🎓',
    ),
    Student(
      id: '002',
      name: 'Fatima Zahra',
      email: 'fatima.zahra@école.tn',
      phone: '+216 92 234 567',
      className: '3ème Année - B',
      status: 'Actif',
      profileImage: '👩‍🎓',
    ),
    Student(
      id: '003',
      name: 'Mohamed Salah',
      email: 'salah.med@école.tn',
      phone: '+216 92 345 678',
      className: '2ème Année - A',
      status: 'Congé',
      profileImage: '👨‍🎓',
    ),
    Student(
      id: '004',
      name: 'Leila Mansour',
      email: 'leila.mansour@école.tn',
      phone: '+216 92 456 789',
      className: '2ème Année - B',
      status: 'Actif',
      profileImage: '👩‍🎓',
    ),
    Student(
      id: '005',
      name: 'Karim Khalil',
      email: 'karim.khalil@école.tn',
      phone: '+216 92 567 890',
      className: '1ère Année - A',
      status: 'Actif',
      profileImage: '👨‍🎓',
    ),
    Student(
      id: '006',
      name: 'Yasmine Bouaziz',
      email: 'yasmine.bouaziz@école.tn',
      phone: '+216 92 678 901',
      className: '1ère Année - B',
      status: 'Absent',
      profileImage: '👩‍🎓',
    ),
  ];

  late List<Student> filteredStudents;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();

    filteredStudents = allStudents;
    searchController.addListener(_filterStudents);
  }

  @override
  void dispose() {
    _controller.dispose();
    searchController.dispose();
    super.dispose();
  }

  void _filterStudents() {
    setState(() {
      searchQuery = searchController.text.toLowerCase();
      filteredStudents = allStudents
          .where((student) =>
              student.name.toLowerCase().contains(searchQuery) ||
              student.email.toLowerCase().contains(searchQuery) ||
              student.className.toLowerCase().contains(searchQuery))
          .toList();
    });
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Actif':
        return Colors.green;
      case 'Congé':
        return Colors.orange;
      case 'Absent':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return CustomPaint(
          painter: BackgroundPainter(_controller.value),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              title: const Text("Étudiants"),
              backgroundColor: Colors.black.withOpacity(0.3),
              foregroundColor: Colors.white,
              elevation: 0,
            ),
            body: Column(
              children: [
                // Barre de recherche
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextField(
                    controller: searchController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Rechercher un étudiant...',
                      hintStyle: TextStyle(color: Colors.grey.shade400),
                      prefixIcon: const Icon(Icons.search, color: Colors.white70),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.1),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: Colors.white.withOpacity(0.2),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: Colors.white.withOpacity(0.2),
                        ),
                      ),
                    ),
                  ),
                ),

                // Statistiques
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatCard(
                        'Total',
                        allStudents.length.toString(),
                        Colors.blue,
                      ),
                      _buildStatCard(
                        'Actifs',
                        allStudents
                            .where((s) => s.status == 'Actif')
                            .length
                            .toString(),
                        Colors.green,
                      ),
                      _buildStatCard(
                        'Absents',
                        allStudents
                            .where((s) => s.status == 'Absent')
                            .length
                            .toString(),
                        Colors.red,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Liste des étudiants
                Expanded(
                  child: filteredStudents.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.person_off,
                                size: 48,
                                color: Colors.white.withOpacity(0.5),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Aucun étudiant trouvé',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.7),
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: filteredStudents.length,
                          itemBuilder: (context, index) {
                            return _buildStudentCard(
                              filteredStudents[index],
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatCard(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(0.5),
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStudentCard(Student student) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withOpacity(0.15),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _showStudentDetails(student),
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                // Avatar
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: _getStatusColor(student.status).withOpacity(0.2),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: _getStatusColor(student.status),
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      student.profileImage,
                      style: const TextStyle(fontSize: 24),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // Informations principales
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        student.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        student.className,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.6),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

                // Badge de statut
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _getStatusColor(student.status).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: _getStatusColor(student.status),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    student.status,
                    style: TextStyle(
                      color: _getStatusColor(student.status),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                // Icône pour voir détails
                Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white.withOpacity(0.5),
                  size: 14,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showStudentDetails(Student student) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A1A),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
            border: Border.all(
              color: Colors.white.withOpacity(0.1),
              width: 1,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color:
                            _getStatusColor(student.status).withOpacity(0.2),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: _getStatusColor(student.status),
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          student.profileImage,
                          style: const TextStyle(fontSize: 30),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            student.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'ID: ${student.id}',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.6),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Détails
                _buildDetailRow('Classe', student.className),
                _buildDetailRow('Email', student.email),
                _buildDetailRow('Téléphone', student.phone),
                _buildDetailRow('Statut', student.status,
                    color: _getStatusColor(student.status)),

                const SizedBox(height: 24),

                // Boutons d'action
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.message),
                        label: const Text('Message'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue.withOpacity(0.2),
                          foregroundColor: Colors.blue,
                          side: BorderSide(
                            color: Colors.blue.withOpacity(0.5),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.phone),
                        label: const Text('Appeler'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.withOpacity(0.2),
                          foregroundColor: Colors.green,
                          side: BorderSide(
                            color: Colors.green.withOpacity(0.5),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value,
      {Color? color}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.6),
              fontSize: 13,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: color ?? Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}