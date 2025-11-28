import 'package:flutter/material.dart';
import 'dart:math';

// IMPORTS DES PAGES
import 'pages/student_page.dart';
import 'pages/calendar_page.dart';
import 'pages/course_page.dart';
import 'pages/settings_page.dart';
import 'pages/absence_declaration_page.dart';

// ============================================================================
// CONSTANTES ET CONFIGURATION
// ============================================================================
class AppColors {
  static const Color primaryDark = Color(0xFF0D0D0D);
  static const Color secondaryDark = Color(0xFF1F1F1F);
  static const Color lightGrey = Color(0xFF9E9E9E);
  static const Color accentWhite = Colors.white;
  static const Color lightBackground = Color(0xFFF5F5F5);
  static const Color accentBlue = Color(0xFF00D9FF);
  static const Color accentOrange = Color(0xFFFF6B35);
}

class AppDimensions {
  static const double paddingStandard = 22.0;
  static const double circleButtonSize = 70.0;
  static const double borderRadiusStandard = 12.0;
  static const double borderRadiusLarge = 40.0;
}

// ============================================================================
// HOME PAGE
// ============================================================================
class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  // Données simulées (à remplacer par vos vraies données)
  final int todayAbsencesCount = 5;
  final String nextCourseName = "Mathématiques";
  final String nextCourseTime = "14:30";
  final String nextCourseRoom = "Salle A203";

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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: _buildAnimatedBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingStandard),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTopBar(),
                const SizedBox(height: 30),
                _buildStatsCards(),
                const Spacer(),
                _buildMainActionButton(),
                const SizedBox(height: 40),
                _buildNavigationButtons(),
                const SizedBox(height: 35),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedBackground({required Widget child}) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, _) {
        return CustomPaint(
          painter: BackgroundPainter(_animationController.value),
          child: child,
        );
      },
    );
  }

  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildProfileAvatar(),
        Row(
          children: [
            _buildIconButton(Icons.videocam, () {
              // Action pour la vidéo
            }),
            const SizedBox(width: 12),
            _buildIconButton(Icons.notifications, () {
              // Action pour les notifications
            }),
          ],
        ),
      ],
    );
  }

  Widget _buildProfileAvatar() {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [Color(0xFF00D9FF), Color(0xFF0088CC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: AppColors.accentWhite.withOpacity(0.2),
          width: 2,
        ),
      ),
      child: ClipOval(
        child: Center(
          child: Icon(
            Icons.person,
            color: AppColors.accentWhite,
            size: 28,
          ),
        ),
      ),
    );
  }

  Widget _buildIconButton(IconData icon, VoidCallback onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.secondaryDark,
        ),
        child: Icon(
          icon,
          color: AppColors.accentWhite,
          size: 24,
        ),
      ),
    );
  }

  // ============================================================================
  // NOUVELLES CARTES DE STATISTIQUES
  // ============================================================================
  Widget _buildStatsCards() {
    return Row(
      children: [
        Expanded(
          child: _buildAbsenceCard(),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildNextCourseCard(),
        ),
      ],
    );
  }

  Widget _buildAbsenceCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.accentOrange.withOpacity(0.8),
            AppColors.accentOrange.withOpacity(0.6),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusStandard),
        boxShadow: [
          BoxShadow(
            color: AppColors.accentOrange.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.person_off_rounded,
                color: AppColors.accentWhite,
                size: 22,
              ),
              const SizedBox(width: 8),
              const Text(
                "Aujourd'hui",
                style: TextStyle(
                  color: AppColors.accentWhite,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            "$todayAbsencesCount",
            style: const TextStyle(
              color: AppColors.accentWhite,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            todayAbsencesCount > 1 ? "absences" : "absence",
            style: TextStyle(
              color: AppColors.accentWhite.withOpacity(0.9),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextCourseCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.accentBlue.withOpacity(0.8),
            AppColors.accentBlue.withOpacity(0.6),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusStandard),
        boxShadow: [
          BoxShadow(
            color: AppColors.accentBlue.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.school_rounded,
                color: AppColors.accentWhite,
                size: 22,
              ),
              const SizedBox(width: 8),
              const Text(
                "Prochain cours",
                style: TextStyle(
                  color: AppColors.accentWhite,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            nextCourseName,
            style: const TextStyle(
              color: AppColors.accentWhite,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(
                Icons.access_time,
                color: AppColors.accentWhite.withOpacity(0.9),
                size: 14,
              ),
              const SizedBox(width: 4),
              Text(
                nextCourseTime,
                style: TextStyle(
                  color: AppColors.accentWhite.withOpacity(0.9),
                  fontSize: 13,
                ),
              ),
              const SizedBox(width: 12),
              Icon(
                Icons.room,
                color: AppColors.accentWhite.withOpacity(0.9),
                size: 14,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  nextCourseRoom,
                  style: TextStyle(
                    color: AppColors.accentWhite.withOpacity(0.9),
                    fontSize: 13,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMainActionButton() {
    return Center(
      child: AnimatedAbsenceButton(
        onPressed: () => _navigateToAbsencePage(context),
      ),
    );
  }

  Widget _buildNavigationButtons() {
    final List<NavigationButtonConfig> buttons = [
      NavigationButtonConfig(
        icon: Icons.person,
        label: "Étudiants",
        pageIndex: 0,
      ),
      NavigationButtonConfig(
        icon: Icons.event,
        label: "Calendrier",
        pageIndex: 1,
      ),
      NavigationButtonConfig(
        icon: Icons.school,
        label: "Cours",
        pageIndex: 2,
      ),
      NavigationButtonConfig(
        icon: Icons.settings,
        label: "Paramètres",
        pageIndex: 3,
      ),
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: buttons.map((config) {
        return AnimatedCircleButton(
          icon: config.icon,
          label: config.label,
          onTap: () => _navigateToPage(context, config.pageIndex),
        );
      }).toList(),
    );
  }

  void _navigateToPage(BuildContext context, int index) {
    final Widget? page = _getPageForIndex(index);
    
    if (page != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => page),
      );
    }
  }

  Widget? _getPageForIndex(int index) {
    switch (index) {
      case 0:
        return const StudentPage();
      case 1:
        return const CalendarPage();
      case 2:
        return const CoursePage();
      case 3:
        return const SettingsPage();
      default:
        return null;
    }
  }

  void _navigateToAbsencePage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AbsenceDeclarationPage()),
    );
  }
}

// ============================================================================
// MODÈLE DE CONFIGURATION
// ============================================================================
class NavigationButtonConfig {
  final IconData icon;
  final String label;
  final int pageIndex;

  NavigationButtonConfig({
    required this.icon,
    required this.label,
    required this.pageIndex,
  });
}

// ============================================================================
// BOUTON DE NAVIGATION CIRCULAIRE ANIMÉ
// ============================================================================
class AnimatedCircleButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const AnimatedCircleButton({
    Key? key,
    required this.icon,
    required this.label,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildCircleIcon(),
          const SizedBox(height: 8),
          _buildLabel(),
        ],
      ),
    );
  }

  Widget _buildCircleIcon() {
    return Container(
      width: AppDimensions.circleButtonSize,
      height: AppDimensions.circleButtonSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [AppColors.secondaryDark, AppColors.primaryDark],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.white24,
            blurRadius: 14,
          ),
        ],
      ),
      child: Icon(icon, color: AppColors.accentWhite, size: 30),
    );
  }

  Widget _buildLabel() {
    return Text(
      label,
      style: const TextStyle(
        color: AppColors.lightGrey,
        fontSize: 12,
      ),
    );
  }
}

// ============================================================================
// BOUTON ANIMÉ DÉCLARER UNE ABSENCE
// ============================================================================
class AnimatedAbsenceButton extends StatefulWidget {
  final VoidCallback onPressed;

  const AnimatedAbsenceButton({Key? key, required this.onPressed})
      : super(key: key);

  @override
  State<AnimatedAbsenceButton> createState() => _AnimatedAbsenceButtonState();
}

class _AnimatedAbsenceButtonState extends State<AnimatedAbsenceButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _setPressed(true),
      onTapUp: (_) => _handleTapUp(),
      onTapCancel: () => _setPressed(false),
      child: AnimatedScale(
        scale: _isPressed ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 150),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 18),
          decoration: BoxDecoration(
            color: AppColors.lightBackground,
            borderRadius: BorderRadius.circular(AppDimensions.borderRadiusLarge),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Text(
            "+ Déclarer une absence",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 17,
            ),
          ),
        ),
      ),
    );
  }

  void _setPressed(bool value) {
    setState(() => _isPressed = value);
  }

  void _handleTapUp() {
    _setPressed(false);
    widget.onPressed();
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