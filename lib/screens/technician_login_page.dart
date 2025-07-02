import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'technician_dashboard.dart';

class TechnicianLoginPage extends StatefulWidget {
  final VoidCallback onLoginSuccess;

  const TechnicianLoginPage({super.key, required this.onLoginSuccess});

  @override
  State<TechnicianLoginPage> createState() => _TechnicianLoginPageState();
}

class _TechnicianLoginPageState extends State<TechnicianLoginPage>
    with TickerProviderStateMixin {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool _obscurePassword = true;
  String? _errorMessage;

  late AnimationController _animationController;
  late AnimationController _geometryController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _geometryController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat();
    
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _animationController, curve: Curves.easeInOut));
    
    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
        .animate(CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic));

    _rotationAnimation = Tween<double>(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _geometryController, curve: Curves.linear));
    
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _geometryController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();
    final result = await AuthService.login(email, password, role: 'technicien');

    setState(() {
      _isLoading = false;
    });

    if (result['success'] == true) {
      final String zone = "Zone Technicien";
      final String name = result['name'] ?? 'Technicien';

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.white),
              const SizedBox(width: 8),
              Text(result['message'] ?? 'Connexion réussie'),
            ],
          ),
          backgroundColor: const Color(0xFF10B981),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      await Future.delayed(const Duration(seconds: 1));
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => TechnicianDashboard(
            technicianName: name,
            technicianZone: zone,
          ),
        ),
      );
    } else {
      setState(() {
        _errorMessage = result['message'] ?? 'Email ou mot de passe incorrect';
      });
    }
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
              Color(0xFFF0FDF4), // Vert très clair
              Color(0xFFDCFCE7), // Vert clair
              Color(0xFFBBF7D0), // Vert moyen clair
            ],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Éléments géométriques de fond
            _buildBackgroundGeometry(size),
            
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.all(isMobile ? 16 : 24),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: isWide ? 1000 : (isTablet ? 800 : double.infinity),
                    ),
                    child: _buildResponsiveLayout(isWide, isTablet, isMobile),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackgroundGeometry(Size screenSize) {
    return AnimatedBuilder(
      animation: _rotationAnimation,
      builder: (context, child) {
        return Stack(
          children: [
            if (screenSize.width > 600) ...[
              // Hexagone en haut à droite - Vert
              Positioned(
                top: screenSize.height * 0.1,
                right: screenSize.width * 0.05,
                child: Transform.rotate(
                  angle: _rotationAnimation.value * 6.28,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFF10B981).withOpacity(0.15),
                          const Color(0xFF059669).withOpacity(0.08),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              
              // Triangle en bas à gauche - Vert
              Positioned(
                bottom: screenSize.height * 0.15,
                left: screenSize.width * 0.03,
                child: Transform.rotate(
                  angle: -_rotationAnimation.value * 3.14,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFF34D399).withOpacity(0.12),
                          const Color(0xFF10B981).withOpacity(0.06),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(6),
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

  Widget _buildResponsiveLayout(bool isWide, bool isTablet, bool isMobile) {
    if (isMobile) {
      return _buildMobileLayout();
    } else {
      return _buildDesktopLayout(isWide);
    }
  }

  Widget _buildDesktopLayout(bool isWide) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Card(
        elevation: 20,
        shadowColor: Colors.black.withOpacity(0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Container(
          height: isWide ? 600 : 550,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: Colors.white,
          ),
          child: Row(
            children: [
              // Section gauche - Technicien Branding avec dégradé vert
              Expanded(
                flex: 1,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF10B981), // Emerald 500
                        Color(0xFF059669), // Emerald 600
                        Color(0xFF047857), // Emerald 700
                      ],
                    ),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(24),
                      bottomLeft: Radius.circular(24),
                    ),
                  ),
                  child: _buildTechnicianBranding(false),
                ),
              ),
              // Section droite - Formulaire
              Expanded(
                flex: 1,
                child: Container(
                  padding: EdgeInsets.all(isWide ? 56 : 48),
                  child: _buildLoginForm(false),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMobileLayout() {
    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Card(
          elevation: 15,
          shadowColor: Colors.black.withOpacity(0.1),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.white,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildTechnicianBranding(true),
                const SizedBox(height: 32),
                _buildLoginForm(true),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTechnicianBranding(bool isMobile) {
    return Padding(
      padding: EdgeInsets.all(isMobile ? 20 : 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Logo Technicien moderne avec icône verte
          Container(
            width: isMobile ? 80 : 100,
            height: isMobile ? 80 : 100,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(isMobile ? 20 : 25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Icon(
              Icons.engineering_outlined,
              size: isMobile ? 40 : 50,
              color: const Color(0xFF10B981), // Icône verte
            ),
          ),
          
          SizedBox(height: isMobile ? 20 : 28),
          
          Text(
            'Technicien',
            style: TextStyle(
              color: isMobile ? const Color(0xFF1E293B) : Colors.white,
              fontSize: isMobile ? 24 : 28,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
          
          SizedBox(height: isMobile ? 8 : 12),
          
          Text(
            'SENELEC',
            style: TextStyle(
              color: isMobile ? const Color(0xFF64748B) : Colors.white70,
              fontSize: isMobile ? 16 : 18,
              letterSpacing: 2,
              fontWeight: FontWeight.w300,
            ),
          ),
          
          SizedBox(height: isMobile ? 16 : 24),
          
          Text(
            'Gérez vos interventions et maintenances avec efficacité',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isMobile ? const Color(0xFF64748B) : Colors.white60,
              fontSize: isMobile ? 13 : 14,
              height: 1.6,
            ),
          ),
          
          if (!isMobile) ...[
            const SizedBox(height: 32),
            
            // Éléments décoratifs
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildFeatureIcon(Icons.electrical_services_outlined, 'Interventions'),
                _buildFeatureIcon(Icons.build_outlined, 'Maintenance'),
                _buildFeatureIcon(Icons.location_on_outlined, 'Géolocalisation'),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFeatureIcon(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
              width: 1,
            ),
          ),
          child: Icon(icon, color: Colors.white, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildLoginForm(bool isMobile) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Connexion',
            style: TextStyle(
              fontSize: isMobile ? 24 : 28,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E293B),
            ),
            textAlign: TextAlign.center,
          ),
          
          SizedBox(height: isMobile ? 6 : 8),
          
          Text(
            'Accès Technicien',
            style: TextStyle(
              fontSize: isMobile ? 14 : 16,
              color: const Color(0xFF64748B),
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          
          SizedBox(height: isMobile ? 24 : 32),
          
          // Champ Email avec couleurs vertes
          TextFormField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Veuillez saisir votre email';
              }
              if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                return 'Format d\'email invalide';
              }
              return null;
            },
            decoration: InputDecoration(
              labelText: 'Adresse email',
              hintText: 'tech@senelec.com',
              prefixIcon: const Icon(Icons.email_outlined, color: Color(0xFF10B981)),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFBBF7D0)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFBBF7D0)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFF10B981), width: 2),
              ),
              filled: true,
              fillColor: const Color(0xFFF0FDF4),
              labelStyle: const TextStyle(color: Color(0xFF64748B)),
              hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
            ),
          ),
          
          SizedBox(height: isMobile ? 16 : 20),
          
          // Champ Mot de passe avec couleurs vertes
          TextFormField(
            controller: _passwordController,
            obscureText: _obscurePassword,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Veuillez saisir votre mot de passe';
              }
              return null;
            },
            decoration: InputDecoration(
              labelText: 'Mot de passe',
              prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFF10B981)),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                  color: const Color(0xFF64748B),
                ),
                onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFBBF7D0)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFBBF7D0)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFF10B981), width: 2),
              ),
              filled: true,
              fillColor: const Color(0xFFF0FDF4),
              labelStyle: const TextStyle(color: Color(0xFF64748B)),
            ),
          ),
          
          SizedBox(height: isMobile ? 12 : 16),
          
          // Message d'erreur
          if (_errorMessage != null)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF2F2),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFFECACA)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.error_outline, color: Color(0xFFDC2626), size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _errorMessage!,
                      style: const TextStyle(color: Color(0xFFDC2626), fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
          
          SizedBox(height: isMobile ? 20 : 24),
          
          // Bouton de connexion vert
          SizedBox(
            height: isMobile ? 52 : 56,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _login,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF10B981), // Vert principal
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 2,
                shadowColor: const Color(0xFF10B981).withOpacity(0.3),
              ),
              child: _isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.login_outlined, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          'Se connecter',
                          style: TextStyle(
                            fontSize: isMobile ? 15 : 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
