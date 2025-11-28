import 'package:flutter/material.dart';
import 'dart:math';

// ============================================================================
// CONSTANTES (copier depuis main.dart ou importer)
// ============================================================================
class AppColors {
  static const Color primaryDark = Color(0xFF0D0D0D);
  static const Color secondaryDark = Color(0xFF1F1F1F);
  static const Color lightGrey = Color(0xFF9E9E9E);
  static const Color accentWhite = Colors.white;
  static const Color lightBackground = Color(0xFFF5F5F5);
}

class AppDimensions {
  static const double paddingStandard = 22.0;
  static const double borderRadiusStandard = 12.0;
}

// ============================================================================
// PAGE DE DÉCLARATION D'ABSENCE
// ============================================================================
class AbsenceDeclarationPage extends StatefulWidget {
  const AbsenceDeclarationPage({Key? key}) : super(key: key);

  @override
  State<AbsenceDeclarationPage> createState() =>
      _AbsenceDeclarationPageState();
}

class _AbsenceDeclarationPageState extends State<AbsenceDeclarationPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  final _formKey = GlobalKey<FormState>();

  // Form fields
  String? _selectedStudent;
  String? _selectedReason;
  DateTime? _startDate;
  DateTime? _endDate;
  final _descriptionController = TextEditingController();

  // Liste d'étudiants (à remplacer par vos vraies données)
  static const List<String> _students = [
    'Ahmed Ben Ali',
    'Fatima Trabelsi',
    'Mohamed Bouazizi',
    'Leila Hamdi',
    'Youssef Gharbi',
  ];

  static const List<String> _absenceReasons = [
    'Maladie',
    'Raison personnelle',
    'Rendez-vous médical',
    'Événement familial',
    'Autre',
  ];

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: AnimatedBuilder(
        animation: _animationController,
        builder: (context, _) {
          return CustomPaint(
            painter: BackgroundPainter(_animationController.value),
            child: SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(AppDimensions.paddingStandard),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(context),
                      const SizedBox(height: 35),
                      _buildForm(),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        _buildBackButton(context),
        const SizedBox(width: 15),
        const Expanded(
          child: Text(
            "Déclarer une absence",
            style: TextStyle(
              color: AppColors.accentWhite,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Container(
        width: 45,
        height: 45,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [AppColors.secondaryDark, AppColors.primaryDark],
          ),
        ),
        child: const Icon(Icons.arrow_back, color: AppColors.accentWhite),
      ),
    );
  }

  Widget _buildForm() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          _buildStudentDropdown(),
          const SizedBox(height: 20),
          _buildReasonDropdown(),
          const SizedBox(height: 20),
          _buildDateSelector(
            label: "Date de début",
            selectedDate: _startDate,
            onTap: () => _selectDate(context, isStartDate: true),
          ),
          const SizedBox(height: 20),
          _buildDateSelector(
            label: "Date de fin",
            selectedDate: _endDate,
            onTap: () => _selectDate(context, isStartDate: false),
          ),
          const SizedBox(height: 20),
          _buildDescriptionField(),
          const SizedBox(height: 35),
          _buildSubmitButton(),
        ],
      ),
    );
  }

  Widget _buildStudentDropdown() {
    return FormFieldWrapper(
      label: "Sélectionner l'étudiant",
      child: DropdownButtonFormField<String>(
        value: _selectedStudent,
        items: _students.map((student) {
          return DropdownMenuItem(
            value: student,
            child: Text(student, style: const TextStyle(color: Colors.black)),
          );
        }).toList(),
        onChanged: (value) => setState(() => _selectedStudent = value),
        decoration: _getInputDecoration(hintText: "Choisir un étudiant"),
        validator: (value) =>
            value == null ? 'Veuillez sélectionner un étudiant' : null,
      ),
    );
  }

  Widget _buildReasonDropdown() {
    return FormFieldWrapper(
      label: "Raison de l'absence",
      child: DropdownButtonFormField<String>(
        value: _selectedReason,
        items: _absenceReasons.map((reason) {
          return DropdownMenuItem(
            value: reason,
            child: Text(reason, style: const TextStyle(color: Colors.black)),
          );
        }).toList(),
        onChanged: (value) => setState(() => _selectedReason = value),
        decoration: _getInputDecoration(hintText: "Choisir une raison"),
        validator: (value) =>
            value == null ? 'Veuillez sélectionner une raison' : null,
      ),
    );
  }

  Widget _buildDateSelector({
    required String label,
    required DateTime? selectedDate,
    required VoidCallback onTap,
  }) {
    return FormFieldWrapper(
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius:
                BorderRadius.circular(AppDimensions.borderRadiusStandard),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                selectedDate != null
                    ? _formatDate(selectedDate)
                    : "Sélectionner une date",
                style: TextStyle(
                  color: selectedDate != null
                      ? Colors.black
                      : Colors.grey.shade600,
                  fontSize: 16,
                ),
              ),
              Icon(
                Icons.calendar_today,
                color: Colors.grey.shade600,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDescriptionField() {
    return FormFieldWrapper(
      label: "Description (Optionnel)",
      child: TextFormField(
        controller: _descriptionController,
        maxLines: 4,
        style: const TextStyle(color: Colors.black),
        decoration: _getInputDecoration(
          hintText: "Ajoutez des détails supplémentaires...",
        ),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _handleSubmit,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.accentWhite,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(AppDimensions.borderRadiusStandard),
          ),
          elevation: 4,
        ),
        child: const Text(
          "Soumettre la déclaration",
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  InputDecoration _getInputDecoration({String? hintText}) {
    return InputDecoration(
      filled: true,
      fillColor: Colors.grey.shade100,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusStandard),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      hintText: hintText,
      hintStyle: TextStyle(color: Colors.grey.shade600),
    );
  }

  String _formatDate(DateTime date) {
    return "${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}";
  }

  Future<void> _selectDate(BuildContext context,
      {required bool isStartDate}) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primaryDark,
              onPrimary: Colors.white,
              surface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      setState(() {
        if (isStartDate) {
          _startDate = pickedDate;
          // Réinitialiser la date de fin si elle est avant la nouvelle date de début
          if (_endDate != null && _endDate!.isBefore(pickedDate)) {
            _endDate = null;
          }
        } else {
          _endDate = pickedDate;
        }
      });
    }
  }

  void _handleSubmit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_startDate == null || _endDate == null) {
      _showErrorSnackBar("Veuillez sélectionner les dates de début et de fin");
      return;
    }

    if (_endDate!.isBefore(_startDate!)) {
      _showErrorSnackBar("La date de fin doit être après la date de début");
      return;
    }

    _submitAbsence();
  }

  void _submitAbsence() {
    // TODO: Enregistrer l'absence dans votre base de données
    // Exemple de données à sauvegarder:
    final absenceData = {
      'student': _selectedStudent,
      'reason': _selectedReason,
      'startDate': _startDate,
      'endDate': _endDate,
      'description': _descriptionController.text,
      'submittedAt': DateTime.now(),
    };

    print('Absence data: $absenceData'); // Pour debug

    _showSuccessSnackBar("Absence déclarée avec succès !");
    _resetForm();
    _navigateBackAfterDelay();
  }

  void _resetForm() {
    _formKey.currentState!.reset();
    setState(() {
      _selectedStudent = null;
      _selectedReason = null;
      _startDate = null;
      _endDate = null;
      _descriptionController.clear();
    });
  }

  void _navigateBackAfterDelay() {
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        Navigator.pop(context);
      }
    });
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}

// ============================================================================
// WIDGET WRAPPER POUR LES CHAMPS DE FORMULAIRE
// ============================================================================
class FormFieldWrapper extends StatelessWidget {
  final String label;
  final Widget child;

  const FormFieldWrapper({
    Key? key,
    required this.label,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.accentWhite,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        child,
      ],
    );
  }
}

// ============================================================================
// BACKGROUND ANIMÉ
// ============================================================================
class BackgroundPainter extends CustomPainter {
  final double animationValue;

  const BackgroundPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    _drawGradientBackground(canvas, size);
    _drawAnimatedCircle(canvas, size);
  }

  void _drawGradientBackground(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = LinearGradient(
        colors: [
          const Color.fromARGB(255, 94, 93, 93)
              .withOpacity(0.5 + sin(animationValue * 2) * 0.15),
          Colors.black.withOpacity(0.9),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);
  }

  void _drawAnimatedCircle(Canvas canvas, Size size) {
    final circlePaint = Paint()
      ..color = Colors.white.withOpacity(0.04)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 50);

    final centerX = size.width * (0.5 + sin(animationValue * 2 * pi) * 0.25);
    final centerY = size.height * (0.5 + cos(animationValue * 2 * pi) * 0.25);

    canvas.drawCircle(Offset(centerX, centerY), 180, circlePaint);
  }

  @override
  bool shouldRepaint(covariant BackgroundPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}