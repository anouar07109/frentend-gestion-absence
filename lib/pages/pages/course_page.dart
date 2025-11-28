import 'package:flutter/material.dart';
import 'background_painter.dart';

class Course {
  final String id;
  final String name;
  final String professor;
  final String description;
  final String classroom;
  final String schedule;
  final int credits;
  final int studentCount;
  final String color;
  final IconData icon;
  final double progress;

  Course({
    required this.id,
    required this.name,
    required this.professor,
    required this.description,
    required this.classroom,
    required this.schedule,
    required this.credits,
    required this.studentCount,
    required this.color,
    required this.icon,
    required this.progress,
  });
}

class CoursePage extends StatefulWidget {
  const CoursePage({super.key});

  @override
  State<CoursePage> createState() => _CoursePageState();
}

class _CoursePageState extends State<CoursePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  TextEditingController searchController = TextEditingController();
  String searchQuery = "";
  String selectedFilter = "Tous";

  final List<Course> allCourses = [
    Course(
      id: 'MATH101',
      name: 'Calcul Différentiel',
      professor: 'Dr. Khalil Mansour',
      description: 'Étude des dérivées et intégrales',
      classroom: 'Salle 101',
      schedule: 'Lun, Mer, Ven - 09:00-10:30',
      credits: 4,
      studentCount: 45,
      color: '#FF6B6B',
      icon: Icons.calculate,
      progress: 0.75,
    ),
    Course(
      id: 'PHYS201',
      name: 'Physique Générale',
      professor: 'Pr. Fatima Zahra',
      description: 'Mécanique classique et thermodynamique',
      classroom: 'Salle 205',
      schedule: 'Mar, Jeu - 10:30-12:00',
      credits: 3,
      studentCount: 52,
      color: '#4ECDC4',
      icon: Icons.science,
      progress: 0.60,
    ),
    Course(
      id: 'PROG102',
      name: 'Programmation Python',
      professor: 'Eng. Ahmed Ben Ali',
      description: 'Développement d\'applications Python avancées',
      classroom: 'Labo Informatique A',
      schedule: 'Lun, Mer - 14:00-15:30',
      credits: 4,
      studentCount: 38,
      color: '#95E1D3',
      icon: Icons.code,
      progress: 0.85,
    ),
    Course(
      id: 'CHEM150',
      name: 'Chimie Organique',
      professor: 'Dr. Leila Bouaziz',
      description: 'Structures et réactions des composés organiques',
      classroom: 'Labo Chimie',
      schedule: 'Mar, Jeu - 13:00-14:30',
      credits: 3,
      studentCount: 35,
      color: '#FFD93D',
      icon: Icons.water_drop,
      progress: 0.70,
    ),
    Course(
      id: 'STAT250',
      name: 'Statistique Appliquée',
      professor: 'Dr. Karim Khalil',
      description: 'Analyse de données et probabilités',
      classroom: 'Salle 301',
      schedule: 'Lun, Jeu - 11:00-12:30',
      credits: 3,
      studentCount: 42,
      color: '#A8E6CF',
      icon: Icons.bar_chart,
      progress: 0.55,
    ),
    Course(
      id: 'ENG301',
      name: 'Anglais Technique',
      professor: 'Ms. Yasmine Mansour',
      description: 'Communication professionnelle en anglais',
      classroom: 'Salle 102',
      schedule: 'Mer, Ven - 15:30-17:00',
      credits: 2,
      studentCount: 50,
      color: '#C7CEEA',
      icon: Icons.language,
      progress: 0.80,
    ),
  ];

  late List<Course> filteredCourses;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();

    filteredCourses = allCourses;
    searchController.addListener(_filterCourses);
  }

  @override
  void dispose() {
    _controller.dispose();
    searchController.dispose();
    super.dispose();
  }

  void _filterCourses() {
    setState(() {
      searchQuery = searchController.text.toLowerCase();
      filteredCourses = allCourses.where((course) {
        final matchesSearch = course.name.toLowerCase().contains(searchQuery) ||
            course.professor.toLowerCase().contains(searchQuery) ||
            course.id.toLowerCase().contains(searchQuery);

        final matchesFilter = selectedFilter == "Tous" ||
            (selectedFilter == "En cours" && course.progress < 1.0) ||
            (selectedFilter == "Terminé" && course.progress >= 1.0);

        return matchesSearch && matchesFilter;
      }).toList();
    });
  }

  Color _getColorFromHex(String hexColor) {
    hexColor = hexColor.replaceAll("#", "");
    if (hexColor.length == 6) {
      return Color(int.parse("FF$hexColor", radix: 16));
    }
    return Colors.grey;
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
              title: const Text("Mes Cours"),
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
                      hintText: 'Rechercher un cours...',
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

                // Filtres
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: ['Tous', 'En cours', 'Terminé']
                          .map((filter) => Padding(
                                padding:
                                    const EdgeInsets.only(right: 8),
                                child: FilterChip(
                                  label: Text(filter),
                                  selected: selectedFilter == filter,
                                  onSelected: (selected) {
                                    setState(() {
                                      selectedFilter = filter;
                                      _filterCourses();
                                    });
                                  },
                                  backgroundColor:
                                      Colors.white.withOpacity(0.1),
                                  selectedColor:
                                      Colors.blue.withOpacity(0.3),
                                  side: BorderSide(
                                    color: selectedFilter == filter
                                        ? Colors.blue
                                        : Colors.white.withOpacity(0.2),
                                  ),
                                  labelStyle: TextStyle(
                                    color: selectedFilter == filter
                                        ? Colors.blue
                                        : Colors.white.withOpacity(0.7),
                                  ),
                                ),
                              ))
                          .toList(),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Statistiques
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatCard(
                        'Total',
                        allCourses.length.toString(),
                        Icons.school,
                        Colors.blue,
                      ),
                      _buildStatCard(
                        'Crédits',
                        allCourses.fold(0, (sum, c) => sum + c.credits)
                            .toString(),
                        Icons.star,
                        Colors.amber,
                      ),
                      _buildStatCard(
                        'Étudiants',
                        allCourses.fold(0, (sum, c) => sum + c.studentCount)
                            .toString(),
                        Icons.people,
                        Colors.green,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Liste des cours
                Expanded(
                  child: filteredCourses.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.school_outlined,
                                size: 48,
                                color: Colors.white.withOpacity(0.5),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Aucun cours trouvé',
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
                          itemCount: filteredCourses.length,
                          itemBuilder: (context, index) {
                            return _buildCourseCard(
                              filteredCourses[index],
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

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.6),
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCourseCard(Course course) {
    final courseColor = _getColorFromHex(course.color);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.white.withOpacity(0.15),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _showCourseDetails(course),
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // En-tête avec icône et titre
                Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: courseColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: courseColor,
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        course.icon,
                        color: courseColor,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            course.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Prof: ${course.professor}',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.6),
                              fontSize: 12,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: courseColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        course.id,
                        style: TextStyle(
                          color: courseColor,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Informations supplémentaires
                Row(
                  children: [
                    _buildInfoChip(Icons.location_on, course.classroom),
                    const SizedBox(width: 10),
                    _buildInfoChip(Icons.schedule, course.schedule),
                  ],
                ),

                const SizedBox(height: 12),

                // Barre de progression
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Progression',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          '${(course.progress * 100).toStringAsFixed(0)}%',
                          style: TextStyle(
                            color: courseColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: course.progress,
                        minHeight: 6,
                        backgroundColor: Colors.white.withOpacity(0.1),
                        valueColor:
                            AlwaysStoppedAnimation<Color>(courseColor),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Badges d'informations
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '${course.credits} crédits',
                        style: const TextStyle(
                          color: Colors.blue,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '${course.studentCount} étudiants',
                        style: const TextStyle(
                          color: Colors.green,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text) {
    return Expanded(
      child: Row(
        children: [
          Icon(icon, color: Colors.white.withOpacity(0.6), size: 14),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: Colors.white.withOpacity(0.6),
                fontSize: 11,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  void _showCourseDetails(Course course) {
    final courseColor = _getColorFromHex(course.color);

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
                        color: courseColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: courseColor,
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        course.icon,
                        color: courseColor,
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            course.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'ID: ${course.id}',
                            style: TextStyle(
                              color: courseColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Détails
                _buildDetailSection('Professeur', course.professor),
                _buildDetailSection('Description', course.description),
                _buildDetailSection('Salle', course.classroom),
                _buildDetailSection('Horaire', course.schedule),

                const SizedBox(height: 16),

                // Badges
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            const Text(
                              'Crédits',
                              style: TextStyle(
                                color: Colors.blue,
                                fontSize: 11,
                              ),
                            ),
                            Text(
                              '${course.credits}',
                              style: const TextStyle(
                                color: Colors.blue,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            const Text(
                              'Étudiants',
                              style: TextStyle(
                                color: Colors.green,
                                fontSize: 11,
                              ),
                            ),
                            Text(
                              '${course.studentCount}',
                              style: const TextStyle(
                                color: Colors.green,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Boutons d'action
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.open_in_browser),
                    label: const Text('Accéder au cours'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: courseColor.withOpacity(0.3),
                      foregroundColor: courseColor,
                      side: BorderSide(color: courseColor),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDetailSection(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.6),
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}