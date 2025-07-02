import 'package:flutter/material.dart';
import 'dart:math';
import 'admin_login_page.dart';
import 'technician_login_page.dart'; // Make sure this file exists and exports TechnicianLoginPage

class HomeScreen extends StatefulWidget {
  final VoidCallback onLogout;

  const HomeScreen({super.key, required this.onLogout});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _geometryController;
  late AnimationController _pulseController;
  
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    
    // Animation principale
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1800),
      vsync: this,
    );

    // Animation géométrique continue
    _geometryController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat();

    // Animation de pulsation
    _pulseController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );

    _rotationAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _geometryController, curve: Curves.linear),
    );

    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _geometryController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isWide = size.width > 1200;
    final isTablet = size.width > 768 && size.width <= 1200;
    final isMobile = size.width <= 768;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.fromARGB(255, 216, 227, 238),
              Color(0xFFE2E8F0),
              Color.fromARGB(255, 207, 215, 224),
            ],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Éléments géométriques modernes
            _buildModernGeometry(size),
            
            SafeArea(
              child: Column(
                children: [
                  _buildHeader(context, isMobile),
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: _buildMainContent(context, isWide, isTablet, isMobile),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModernGeometry(Size screenSize) {
    return AnimatedBuilder(
      animation: Listenable.merge([_rotationAnimation, _pulseAnimation]),
      builder: (context, child) {
        return Stack(
          children: [
            // Formes géométriques responsives
            if (screenSize.width > 600) ...[
              // Hexagone rotatif en haut à droite
              Positioned(
                top: screenSize.height * 0.1,
                right: screenSize.width * 0.05,
                child: Transform.rotate(
                  angle: _rotationAnimation.value * 6.28,
                  child: Transform.scale(
                    scale: _pulseAnimation.value * 0.8,
                    child: Container(
                      width: screenSize.width * 0.08,
                      height: screenSize.width * 0.08,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFF3B82F6).withOpacity(0.15),
                            const Color(0xFF1D4ED8).withOpacity(0.05),
                          ],
                        ),
                        shape: BoxShape.rectangle,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: CustomPaint(
                        painter: HexagonPainter(
                          color: const Color(0xFF3B82F6).withOpacity(0.1),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              
              // Triangle en bas à gauche
              Positioned(
                bottom: screenSize.height * 0.2,
                left: screenSize.width * 0.03,
                child: Transform.rotate(
                  angle: -_rotationAnimation.value * 3.14,
                  child: Transform.scale(
                    scale: _pulseAnimation.value * 0.6,
                    child: Container(
                      width: screenSize.width * 0.06,
                      height: screenSize.width * 0.06,
                      child: CustomPaint(
                        painter: TrianglePainter(
                          color: const Color(0xFF10B981).withOpacity(0.12),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              
              // Losange au centre droit
              Positioned(
                top: screenSize.height * 0.4,
                right: screenSize.width * 0.02,
                child: Transform.rotate(
                  angle: _rotationAnimation.value * 4.71,
                  child: Transform.scale(
                    scale: _pulseAnimation.value * 0.7,
                    child: Container(
                      width: screenSize.width * 0.05,
                      height: screenSize.width * 0.05,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFF8B5CF6).withOpacity(0.15),
                            const Color(0xFF7C3AED).withOpacity(0.05),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      transform: Matrix4.rotationZ(0.785398), // 45 degrés
                    ),
                  ),
                ),
              ),
            ],
            
            // Éléments plus petits pour mobile
            if (screenSize.width <= 600) ...[
              Positioned(
                top: screenSize.height * 0.15,
                right: 20,
                child: Transform.rotate(
                  angle: _rotationAnimation.value * 6.28,
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFF3B82F6).withOpacity(0.2),
                          const Color(0xFF1D4ED8).withOpacity(0.1),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              ),
              
              Positioned(
                bottom: screenSize.height * 0.25,
                left: 15,
                child: Transform.scale(
                  scale: _pulseAnimation.value * 0.8,
                  child: Container(
                    width: 25,
                    height: 25,
                    child: CustomPaint(
                      painter: TrianglePainter(
                        color: const Color(0xFF10B981).withOpacity(0.15),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context, bool isMobile) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 16 : 24,
            vertical: isMobile ? 16 : 20,
          ),
          child: isMobile ? _buildMobileHeader(context) : _buildDesktopHeader(context),
        ),
      ),
    );
  }

  Widget _buildMobileHeader(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            // Logo SENELEC avec animation de pulsation
            AnimatedBuilder(
              animation: _pulseAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _pulseAnimation.value * 0.9,
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF475569), Color(0xFF64748B)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF475569).withOpacity(0.4),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Text(
                        'S',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            
            const SizedBox(width: 12),
            
            // Titre
            Expanded(
              child: ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [Color(0xFF1E293B), Color(0xFF475569)],
                ).createShader(bounds),
                child: const Text(
                  'SENELEC Express',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
            
            // Bouton de déconnexion
            _buildLogoutButton(context, true),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Plateforme de gestion électrique moderne',
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey[600],
            fontWeight: FontWeight.w400,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildDesktopHeader(BuildContext context) {
    return Row(
      children: [
        // Logo SENELEC avec animation de pulsation
        AnimatedBuilder(
          animation: _pulseAnimation,
          builder: (context, child) {
            return Transform.scale(
              scale: _pulseAnimation.value * 0.95,
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF475569), Color(0xFF64748B)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF475569).withOpacity(0.4),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Center(
                  child: Text(
                    'S',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        
        const SizedBox(width: 16),
        
        // Titre et sous-titre
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [Color(0xFF1E293B), Color(0xFF475569)],
                ).createShader(bounds),
                child: const Text(
                  'SENELEC Express',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              Text(
                'Plateforme de gestion électrique moderne',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
        
        // Bouton de déconnexion
        _buildLogoutButton(context, false),
      ],
    );
  }

  Widget _buildLogoutButton(BuildContext context, bool isMobile) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => _showLogoutDialog(context),
          child: Padding(
            padding: EdgeInsets.all(isMobile ? 10 : 12),
            child: Icon(
              Icons.logout_outlined,
              color: const Color(0xFF64748B),
              size: isMobile ? 18 : 20,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMainContent(BuildContext context, bool isWide, bool isTablet, bool isMobile) {
    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: Padding(
            padding: EdgeInsets.all(isMobile ? 16 : 24),
            child: Column(
              children: [
                // Section de bienvenue responsive
                _buildWelcomeSection(isMobile),
                
                SizedBox(height: isMobile ? 24 : 40),
                
                // Cartes de sélection responsives
                _buildResponsiveSelectionCards(context, isWide, isTablet, isMobile),
                
                SizedBox(height: isMobile ? 24 : 40),
                
                // Footer
                _buildFooter(isMobile),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeSection(bool isMobile) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(isMobile ? 20 : 24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 25,
            offset: const Offset(0, 8),
            spreadRadius: 2,
          ),
        ],
        border: Border.all(
          color: Colors.white.withOpacity(0.8),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // Titre principal avec gradient
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Color(0xFF1E293B), Color(0xFF475569)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ).createShader(bounds),
            child: Text(
              'Bienvenue sur SENELEC Express',
              style: TextStyle(
                fontSize: isMobile ? 24 : 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: -0.5,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          
          SizedBox(height: isMobile ? 12 : 16),
          
          Text(
            'Choisissez votre espace de travail pour accéder aux fonctionnalités dédiées à votre rôle',
            style: TextStyle(
              fontSize: isMobile ? 14 : 16,
              color: Colors.grey[600],
              height: 1.6,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
          
          SizedBox(height: isMobile ? 20 : 32),
          
          // Indicateurs de fonctionnalités responsifs
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth < 400) {
                // Mobile très petit - 2x2 grid
                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildAnimatedFeatureIndicator(
                          Icons.dashboard_outlined,
                          'Gestion',
                          const Color(0xFF3B82F6),
                          0,
                          true,
                        ),
                        _buildAnimatedFeatureIndicator(
                          Icons.people_outline,
                          'Clients',
                          const Color(0xFF10B981),
                          200,
                          true,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildAnimatedFeatureIndicator(
                          Icons.analytics_outlined,
                          'Rapports',
                          const Color(0xFF8B5CF6),
                          400,
                          true,
                        ),
                        _buildAnimatedFeatureIndicator(
                          Icons.settings_outlined,
                          'Maintenance',
                          const Color(0xFFF59E0B),
                          600,
                          true,
                        ),
                      ],
                    ),
                  ],
                );
              } else {
                // Tablette et desktop - ligne horizontale
                return Wrap(
                  alignment: WrapAlignment.spaceEvenly,
                  spacing: isMobile ? 16 : 24,
                  runSpacing: isMobile ? 16 : 20,
                  children: [
                    _buildAnimatedFeatureIndicator(
                      Icons.dashboard_outlined,
                      'Gestion',
                      const Color(0xFF3B82F6),
                      0,
                      isMobile,
                    ),
                    _buildAnimatedFeatureIndicator(
                      Icons.people_outline,
                      'Clients',
                      const Color(0xFF10B981),
                      200,
                      isMobile,
                    ),
                    _buildAnimatedFeatureIndicator(
                      Icons.analytics_outlined,
                      'Rapports',
                      const Color(0xFF8B5CF6),
                      400,
                      isMobile,
                    ),
                    _buildAnimatedFeatureIndicator(
                      Icons.settings_outlined,
                      'Maintenance',
                      const Color(0xFFF59E0B),
                      600,
                      isMobile,
                    ),
                  ],
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedFeatureIndicator(IconData icon, String label, Color color, int delay, bool isSmall) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 800 + delay),
      tween: Tween(begin: 0.0, end: 1.0),
      curve: Curves.elasticOut,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(isSmall ? 12 : 16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      color.withOpacity(0.15),
                      color.withOpacity(0.05),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(isSmall ? 12 : 16),
                  border: Border.all(
                    color: color.withOpacity(0.2),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(icon, color: color, size: isSmall ? 24 : 28),
              ),
              SizedBox(height: isSmall ? 8 : 12),
              Text(
                label,
                style: TextStyle(
                  fontSize: isSmall ? 11 : 13,
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildResponsiveSelectionCards(BuildContext context, bool isWide, bool isTablet, bool isMobile) {
    if (isMobile) {
      // Mobile - cartes empilées
      return Column(
        children: [
          _buildAdminCard(context, isMobile),
          const SizedBox(height: 20),
          _buildTechnicianCard(context, isMobile),
        ],
      );
    } else {
      // Tablette et desktop - cartes côte à côte
      return IntrinsicHeight(
        child: Row(
          children: [
            Expanded(child: _buildAdminCard(context, false)),
            SizedBox(width: isWide ? 32 : 24),
            Expanded(child: _buildTechnicianCard(context, false)),
          ],
        ),
      );
    }
  }

  Widget _buildAdminCard(BuildContext context, bool isMobile) {
    return _buildRoleCard(
      context: context,
      title: 'Espace Administrateur',
      subtitle: 'Gestion complète du système',
      icon: Icons.admin_panel_settings_outlined,
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8), Color(0xFF1E40AF)],
      ),
      features: ['Tableau de bord avancé', 'Gestion des utilisateurs', 'Rapports détaillés'],
      onTap: () => _navigateToLogin(context, 'admin'),
      delay: 0,
      isMobile: isMobile,
    );
  }

  Widget _buildTechnicianCard(BuildContext context, bool isMobile) {
    return _buildRoleCard(
      context: context,
      title: 'Espace Technicien',
      subtitle: 'Interventions sur le terrain',
      icon: Icons.engineering_outlined,
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF10B981), Color(0xFF047857), Color(0xFF065F46)],
      ),
      features: ['Missions assignées', 'Rapports d\'intervention', 'Géolocalisation GPS'],
      onTap: () => _navigateToLogin(context, 'technician'),
      delay: 300,
      isMobile: isMobile,
    );
  }

  Widget _buildRoleCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required Gradient gradient,
    required List<String> features,
    required VoidCallback onTap,
    required int delay,
    required bool isMobile,
  }) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 1000 + delay),
      tween: Tween(begin: 0.0, end: 1.0),
      curve: Curves.elasticOut,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(isMobile ? 20 : 24),
              child: Container(
                height: isMobile ? 380 : null,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(isMobile ? 20 : 24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 25,
                      offset: const Offset(0, 10),
                      spreadRadius: 2,
                    ),
                  ],
                  border: Border.all(
                    color: Colors.white.withOpacity(0.8),
                    width: 1,
                  ),
                ),
                child: Column(
                  children: [
                    // Header avec gradient
                    Container(
                      padding: EdgeInsets.all(isMobile ? 20 : 28),
                      decoration: BoxDecoration(
                        gradient: gradient,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(isMobile ? 20 : 24),
                          topRight: Radius.circular(isMobile ? 20 : 24),
                        ),
                      ),
                      child: Column(
                        children: [
                          // Icône avec effet de brillance
                          Container(
                            padding: EdgeInsets.all(isMobile ? 14 : 18),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.25),
                              borderRadius: BorderRadius.circular(isMobile ? 16 : 20),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.3),
                                width: 1,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Icon(icon, size: isMobile ? 36 : 44, color: Colors.white),
                          ),
                          
                          SizedBox(height: isMobile ? 16 : 20),
                          
                          Text(
                            title,
                            style: TextStyle(
                              fontSize: isMobile ? 18 : 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          
                          SizedBox(height: isMobile ? 6 : 8),
                          
                          Text(
                            subtitle,
                            style: TextStyle(
                              fontSize: isMobile ? 13 : 15,
                              color: Colors.white.withOpacity(0.9),
                              fontWeight: FontWeight.w400,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    
                    // Contenu avec fonctionnalités
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.all(isMobile ? 16 : 24),
                        child: Column(
                          children: [
                            Text(
                              'Fonctionnalités principales :',
                              style: TextStyle(
                                fontSize: isMobile ? 15 : 17,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF374151),
                              ),
                            ),
                            
                            SizedBox(height: isMobile ? 12 : 20),
                            
                            ...features.asMap().entries.map((entry) {
                              int index = entry.key;
                              String feature = entry.value;
                              return TweenAnimationBuilder<double>(
                                duration: Duration(milliseconds: 600 + (index * 200)),
                                tween: Tween(begin: 0.0, end: 1.0),
                                curve: Curves.easeOutBack,
                                builder: (context, animValue, child) {
                                  return Transform.translate(
                                    offset: Offset((1 - animValue) * 50, 0),
                                    child: Opacity(
                                      opacity: animValue,
                                      child: Padding(
                                        padding: EdgeInsets.only(bottom: isMobile ? 8 : 12),
                                        child: Row(
                                          children: [
                                            Container(
                                              width: isMobile ? 6 : 8,
                                              height: isMobile ? 6 : 8,
                                              decoration: BoxDecoration(
                                                gradient: gradient,
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                            ),
                                            SizedBox(width: isMobile ? 12 : 16),
                                            Expanded(
                                              child: Text(
                                                feature,
                                                style: TextStyle(
                                                  fontSize: isMobile ? 13 : 15,
                                                  color: Colors.grey[700],
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              );
                            }).toList(),
                            
                            const Spacer(),
                            
                            // Bouton d'accès
                            Container(
                              width: double.infinity,
                              height: isMobile ? 48 : 52,
                              decoration: BoxDecoration(
                                gradient: gradient,
                                borderRadius: BorderRadius.circular(isMobile ? 14 : 16),
                                boxShadow: [
                                  BoxShadow(
                                    color: gradient.colors.first.withOpacity(0.4),
                                    blurRadius: 12,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: onTap,
                                  borderRadius: BorderRadius.circular(isMobile ? 14 : 16),
                                  child: Center(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.arrow_forward_rounded, color: Colors.white, size: isMobile ? 20 : 22),
                                        SizedBox(width: isMobile ? 8 : 12),
                                        Text(
                                          'Accéder à l\'espace',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: isMobile ? 14 : 16,
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: 0.5,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildFooter(bool isMobile) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Container(
        padding: EdgeInsets.all(isMobile ? 16 : 24),
        child: Column(
          children: [
            Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    Colors.grey[300]!,
                    Colors.transparent,
                  ],
                ),
              ),
            ),
            SizedBox(height: isMobile ? 12 : 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.copyright_rounded, size: isMobile ? 14 : 16, color: Colors.grey[500]),
                SizedBox(width: isMobile ? 6 : 8),
                Text(
                  '2025 SENELEC - Tous droits réservés',
                  style: TextStyle(
                    fontSize: isMobile ? 11 : 12,
                    color: Colors.grey[500],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            SizedBox(height: isMobile ? 6 : 8),
            Container(
              padding: EdgeInsets.symmetric(horizontal: isMobile ? 8 : 12, vertical: isMobile ? 3 : 4),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(isMobile ? 8 : 12),
              ),
              child: Text(
                'Version 1.0.0',
                style: TextStyle(
                  fontSize: isMobile ? 9 : 10,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToLogin(BuildContext context, String role) {
    if (role == 'admin') {
      Navigator.of(context).push(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => AdminLoginPage(
            onLoginSuccess: () {
              Navigator.pushReplacementNamed(context, '/admin');
            },
          ),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(1.0, 0.0),
                end: Offset.zero,
              ).animate(CurvedAnimation(
                parent: animation,
                curve: Curves.easeInOutCubic,
              )),
              child: FadeTransition(
                opacity: animation,
                child: child,
              ),
            );
          },
          transitionDuration: const Duration(milliseconds: 600),
        ),
      );
    } else if (role == 'technician') {
      Navigator.of(context).push(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => TechnicianLoginPage(
            onLoginSuccess: () {
              Navigator.pushReplacementNamed(context, '/technicien');
            },
          ),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(1.0, 0.0),
                end: Offset.zero,
              ).animate(CurvedAnimation(
                parent: animation,
                curve: Curves.easeInOutCubic,
              )),
              child: FadeTransition(
                opacity: animation,
                child: child,
              ),
            );
          },
          transitionDuration: const Duration(milliseconds: 600),
        ),
      );
    }
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 10,
          backgroundColor: Colors.white,
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFEF4444).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.logout_rounded, color: Color(0xFFEF4444), size: 24),
              ),
              const SizedBox(width: 12),
              const Text(
                'Déconnexion',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E293B),
                ),
              ),
            ],
          ),
          content: const Text(
            'Êtes-vous sûr de vouloir vous déconnecter de la plateforme ?',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF64748B),
              height: 1.5,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: Text(
                'Annuler',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                widget.onLogout();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFEF4444),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 2,
              ),
              child: const Text(
                'Déconnexion',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        );
      },
    );
  }
}

// Painters personnalisés pour les formes géométriques
class HexagonPainter extends CustomPainter {
  final Color color;

  HexagonPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    for (int i = 0; i < 6; i++) {
      final angle = (i * 60) * (3.14159 / 180);
      final x = center.dx + radius * cos(angle);
      final y = center.dy + radius * sin(angle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class TrianglePainter extends CustomPainter {
  final Color color;

  TrianglePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(size.width / 2, 0);
    path.lineTo(0, size.height);
    path.lineTo(size.width, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}