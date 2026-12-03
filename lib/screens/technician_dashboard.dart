import 'package:flutter/material.dart';
import '../widgets/logout_button.dart';

class TechnicianDashboard extends StatefulWidget {
  final String technicianName;
  final String technicianZone;

  const TechnicianDashboard({
    super.key,
    required this.technicianName,
    required this.technicianZone,
  });

  @override
  State<TechnicianDashboard> createState() => _TechnicianDashboardState();
}

class _TechnicianDashboardState extends State<TechnicianDashboard>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late AnimationController _animationController;
  late AnimationController _floatingController;
  
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _floatingAnimation;

  // Données simulées pour les tâches assignées
  List<Map<String, dynamic>> _assignedTasks = [
    {
      'id': 'ABN-001',
      'type': 'Abonnement',
      'clientName': 'Amadou Diallo',
      'phone': '77 123 45 67',
      'address': 'Dakar, Plateau',
      'zone': 'Dakar Centre',
      'serviceType': 'Woyofal',
      'status': 'Nouveau',
      'priority': 'Normal',
      'assignedDate': '2025-01-15',
      'description': 'Demande d\'abonnement électrique pour nouveau logement',
      'adminComments': 'Installation standard requise',
      'technicianComments': '',
      'isRead': false,
      'needsMoreInfo': false,
    },
    {
      'id': 'REC-001',
      'type': 'Réclamation',
      'clientName': 'Ousmane Ndiaye',
      'phone': '78 456 78 90',
      'address': 'Saint-Louis, Sor',
      'zone': 'Saint-Louis',
      'serviceType': 'Coupure fréquente',
      'status': 'En cours',
      'priority': 'Urgent',
      'assignedDate': '2025-01-16',
      'description': 'Coupures répétées depuis 3 jours dans le quartier',
      'adminComments': 'Vérifier le transformateur local',
      'technicianComments': 'Inspection programmée pour demain matin',
      'isRead': true,
      'needsMoreInfo': false,
    },
    {
      'id': 'REC-002',
      'type': 'Réclamation',
      'clientName': 'Awa Diop',
      'phone': '77 321 54 87',
      'address': 'Kaolack, Médina',
      'zone': 'Kaolack',
      'serviceType': 'Problème compteur',
      'status': 'Nouveau',
      'priority': 'Normal',
      'assignedDate': '2025-01-15',
      'description': 'Compteur défaillant, affichage incorrect',
      'adminComments': 'Remplacer si nécessaire',
      'technicianComments': '',
      'isRead': false,
      'needsMoreInfo': true,
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _floatingController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat(reverse: true);

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );

    _floatingAnimation = Tween<double>(begin: -8.0, end: 8.0).animate(
      CurvedAnimation(parent: _floatingController, curve: Curves.easeInOut),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _animationController.dispose();
    _floatingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isWide = size.width > 1200;
    final isTablet = size.width > 768 && size.width <= 1200;
    final isMobile = size.width <= 768;

    return Scaffold(
      backgroundColor: const Color(0xFFF0FDF4), // Vert très clair
      body: Stack(
        children: [
          // Éléments décoratifs flottants verts
          _buildFloatingElements(),
          
          Column(
            children: [
              _buildAppBar(isMobile),
              _buildHeader(isMobile),
              _buildTabBar(isMobile),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildDashboardTab(isWide, isTablet, isMobile),
                    _buildTasksTab(isWide, isTablet, isMobile),
                    _buildCompletedTab(isWide, isTablet, isMobile),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingElements() {
    return AnimatedBuilder(
      animation: _floatingAnimation,
      builder: (context, child) {
        return Stack(
          children: [
            // Cercles flottants avec couleurs vertes
            Positioned(
              top: 120 + _floatingAnimation.value,
              right: 60,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF10B981).withOpacity(0.1),
                      const Color(0xFF059669).withOpacity(0.05),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 300 - _floatingAnimation.value,
              left: 40,
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF34D399).withOpacity(0.12),
                      const Color(0xFF10B981).withOpacity(0.06),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 200 + _floatingAnimation.value * 0.5,
              right: 100,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF047857).withOpacity(0.1),
                      const Color(0xFF059669).withOpacity(0.05),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar(bool isMobile) {
    return PreferredSize(
      preferredSize: Size.fromHeight(isMobile ? 70 : 80),
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 16 : 24,
                vertical: isMobile ? 8 : 12,
              ),
              child: Row(
                children: [
                  // Logo SENELEC avec animation verte
                  TweenAnimationBuilder<double>(
                    duration: const Duration(milliseconds: 800),
                    tween: Tween(begin: 0.0, end: 1.0),
                    builder: (context, value, child) {
                      return Transform.scale(
                        scale: value,
                        child: Container(
                          width: isMobile ? 44 : 48,
                          height: isMobile ? 44 : 48,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF10B981), Color(0xFF059669)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF10B981).withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              'T',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: isMobile ? 18 : 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  
                  SizedBox(width: isMobile ? 10 : 12),
                  
                  // Titre responsive
                  if (!isMobile) ...[
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'SENELEC',
                          style: TextStyle(
                            color: Color(0xFF1E293B),
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Technicien',
                          style: TextStyle(
                            color: const Color(0xFF64748B),
                            fontSize: isMobile ? 10 : 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ] else ...[
                    const Expanded(
                      child: Text(
                        'SENELEC Tech',
                        style: TextStyle(
                          color: Color(0xFF1E293B),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                  
                  const Spacer(),

                  const LogoutButton(color: Color(0xFF10B981)),

                  // Notifications
                  Stack(
                    children: [
                      Container(
                        margin: EdgeInsets.all(isMobile ? 6 : 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0FDF4),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.notifications_outlined,
                            color: const Color(0xFF10B981),
                            size: isMobile ? 20 : 24,
                          ),
                        ),
                      ),
                      if (_getNewTasksCount() > 0)
                        Positioned(
                          right: isMobile ? 6 : 8,
                          top: isMobile ? 6 : 8,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEF4444),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                            child: Text(
                              '${_getNewTasksCount()}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                    ],
                  ),
                  
                  if (!isMobile) ...[
                    SizedBox(width: isMobile ? 8 : 16),
                    
                    // Profil technicien
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0FDF4),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.engineering_outlined,
                            color: Color(0xFF10B981),
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              widget.technicianName,
                              style: const TextStyle(
                                color: Color(0xFF1E293B),
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              widget.technicianZone,
                              style: const TextStyle(
                                color: Color(0xFF10B981),
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(bool isMobile) {
    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
          padding: EdgeInsets.all(isMobile ? 16 : 24),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                spreadRadius: 0,
                blurRadius: 10,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isMobile ? 'Dashboard Technicien' : 'Tableau de Bord Technicien',
                style: TextStyle(
                  fontSize: isMobile ? 22 : 28,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                  letterSpacing: -0.5,
                ),
              ),
              SizedBox(height: isMobile ? 6 : 8),
              Text(
                isMobile 
                  ? 'Zone: ${widget.technicianZone}'
                  : 'Gestion des interventions - Zone: ${widget.technicianZone}',
                style: TextStyle(
                  fontSize: isMobile ? 14 : 16,
                  color: const Color(0xFF64748B),
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabBar(bool isMobile) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 24,
        vertical: 8,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF0FDF4),
          borderRadius: BorderRadius.circular(12),
        ),
        child: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: const Color(0xFF64748B),
          indicator: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF10B981), Color(0xFF059669)],
            ),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF10B981).withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          indicatorSize: TabBarIndicatorSize.tab,
          dividerColor: Colors.transparent,
          tabs: [
            Tab(
              child: _buildTabContent(
                Icons.dashboard_outlined,
                isMobile ? 'Dashboard' : 'Tableau de Bord',
                0,
                isMobile,
              ),
            ),
            Tab(
              child: _buildTabContent(
                Icons.assignment_outlined,
                'Tâches',
                _getNewTasksCount(),
                isMobile,
              ),
            ),
            Tab(
              child: _buildTabContent(
                Icons.check_circle_outline,
                'Terminées',
                _getCompletedCount(),
                isMobile,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabContent(IconData icon, String label, int count, bool isMobile) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: isMobile ? 16 : 18),
        if (!isMobile || label.length < 12) ...[
          SizedBox(width: isMobile ? 4 : 8),
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: isMobile ? 12 : 14,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
        if (count > 0) ...[
          SizedBox(width: isMobile ? 4 : 6),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 4 : 6,
              vertical: 2,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFEF4444),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '$count',
              style: TextStyle(
                fontSize: isMobile ? 9 : 10,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildDashboardTab(bool isWide, bool isTablet, bool isMobile) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Statistiques responsives
          LayoutBuilder(
            builder: (context, constraints) {
              int crossAxisCount;
              double childAspectRatio;
              
              if (isMobile) {
                crossAxisCount = 2;
                childAspectRatio = 1.1;
              } else if (isTablet) {
                crossAxisCount = 4;
                childAspectRatio = 1.2;
              } else {
                crossAxisCount = 4;
                childAspectRatio = 1.3;
              }
              
              return GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: isMobile ? 12 : 16,
                mainAxisSpacing: isMobile ? 12 : 16,
                childAspectRatio: childAspectRatio,
                children: [
                  _buildStatCard(
                    'Nouvelles Tâches',
                    '${_getNewTasksCount()}',
                    Icons.fiber_new_outlined,
                    const Color(0xFF10B981),
                    isMobile,
                    0,
                  ),
                  _buildStatCard(
                    'En Cours',
                    '${_getInProgressCount()}',
                    Icons.pending_outlined,
                    const Color(0xFFF59E0B),
                    isMobile,
                    200,
                  ),
                  _buildStatCard(
                    'Urgentes',
                    '${_getUrgentCount()}',
                    Icons.priority_high_outlined,
                    const Color(0xFFEF4444),
                    isMobile,
                    400,
                  ),
                  _buildStatCard(
                    'Terminées',
                    '${_getCompletedCount()}',
                    Icons.check_circle_outline,
                    const Color(0xFF10B981),
                    isMobile,
                    600,
                  ),
                ],
              );
            },
          ),
          
          SizedBox(height: isMobile ? 24 : 32),
          
          // Tâches urgentes
          Text(
            'Tâches Prioritaires',
            style: TextStyle(
              fontSize: isMobile ? 18 : 22,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E293B),
            ),
          ),
          SizedBox(height: isMobile ? 12 : 16),
          
          ..._getUrgentTasks().map((task) => _buildUrgentTaskCard(task, isMobile)),
          
          SizedBox(height: isMobile ? 24 : 32),
          
          // Activité récente
          Text(
            'Activité Récente',
            style: TextStyle(
              fontSize: isMobile ? 18 : 22,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E293B),
            ),
          ),
          SizedBox(height: isMobile ? 12 : 16),
          
          _buildRecentActivity(isMobile),
        ],
      ),
    );
  }

  Widget _buildTasksTab(bool isWide, bool isTablet, bool isMobile) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header responsive
          if (isMobile) ...[
            Text(
              'Mes Tâches',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF10B981),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                '${_assignedTasks.length} tâches assignées',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ),
          ] else ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Tâches Assignées',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E293B),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF10B981), Color(0xFF059669)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${_assignedTasks.length} tâches',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ],
          
          SizedBox(height: isMobile ? 16 : 24),
          
          // Liste des tâches
          ..._assignedTasks.map((task) => _buildTaskCard(task, isMobile)),
        ],
      ),
    );
  }

  Widget _buildCompletedTab(bool isWide, bool isTablet, bool isMobile) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tâches Terminées',
            style: TextStyle(
              fontSize: isMobile ? 20 : 24,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E293B),
            ),
          ),
          SizedBox(height: isMobile ? 16 : 24),
          
          // Placeholder pour les tâches terminées
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Container(
              padding: EdgeInsets.all(isMobile ? 32 : 48),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.white,
                border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    size: isMobile ? 48 : 64,
                    color: const Color(0xFF10B981),
                  ),
                  SizedBox(height: isMobile ? 16 : 24),
                  Text(
                    'Aucune tâche terminée',
                    style: TextStyle(
                      fontSize: isMobile ? 18 : 20,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF1E293B),
                    ),
                  ),
                  SizedBox(height: isMobile ? 8 : 12),
                  Text(
                    'Les tâches terminées apparaîtront ici',
                    style: TextStyle(
                      fontSize: isMobile ? 14 : 16,
                      color: const Color(0xFF64748B),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color, bool isMobile, int delay) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 800 + delay),
      tween: Tween(begin: 0.0, end: 1.0),
      curve: Curves.elasticOut,
      builder: (context, animValue, child) {
        return Transform.scale(
          scale: animValue,
          child: Card(
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Container(
              padding: EdgeInsets.all(isMobile ? 16 : 24),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.white,
                border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(isMobile ? 10 : 12),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: color, size: isMobile ? 24 : 28),
                  ),
                  SizedBox(height: isMobile ? 12 : 16),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: isMobile ? 24 : 32,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  SizedBox(height: isMobile ? 6 : 8),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: isMobile ? 12 : 14,
                      color: const Color(0xFF64748B),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTaskCard(Map<String, dynamic> task, bool isMobile) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 600),
      tween: Tween(begin: 0.0, end: 1.0),
      curve: Curves.easeOutBack,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, (1 - value) * 20),
          child: Opacity(
            opacity: value,
            child: Card(
              margin: EdgeInsets.only(bottom: isMobile ? 12 : 16),
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                  border: Border.all(
                    color: task['isRead'] ? const Color(0xFFE2E8F0) : const Color(0xFF10B981),
                    width: task['isRead'] ? 1 : 2,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.all(isMobile ? 16 : 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header de la carte
                      _buildTaskCardHeader(task, isMobile),
                      
                      SizedBox(height: isMobile ? 12 : 16),
                      
                      // Informations client
                      _buildClientInfo(task, isMobile),
                      
                      SizedBox(height: isMobile ? 12 : 16),
                      
                      // Description
                      Container(
                        padding: EdgeInsets.all(isMobile ? 12 : 16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          task['description'],
                          style: TextStyle(
                            color: const Color(0xFF475569),
                            fontSize: isMobile ? 13 : 14,
                            height: 1.5,
                          ),
                        ),
                      ),
                      
                      // Commentaires admin
                      if (task['adminComments'].isNotEmpty) ...[
                        SizedBox(height: isMobile ? 12 : 16),
                        Container(
                          padding: EdgeInsets.all(isMobile ? 10 : 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEF3C7),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFFDE68A)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.admin_panel_settings_outlined, color: Color(0xFF92400E), size: 18),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Admin: ${task['adminComments']}',
                                  style: TextStyle(
                                    color: const Color(0xFF92400E),
                                    fontWeight: FontWeight.w600,
                                    fontSize: isMobile ? 13 : 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      
                      // Commentaires technicien
                      if (task['technicianComments'].isNotEmpty) ...[
                        SizedBox(height: isMobile ? 12 : 16),
                        Container(
                          padding: EdgeInsets.all(isMobile ? 10 : 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFECFDF5),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFBBF7D0)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.engineering_outlined, color: Color(0xFF047857), size: 18),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Moi: ${task['technicianComments']}',
                                  style: TextStyle(
                                    color: const Color(0xFF047857),
                                    fontWeight: FontWeight.w600,
                                    fontSize: isMobile ? 13 : 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      
                      SizedBox(height: isMobile ? 16 : 20),
                      
                      // Boutons d'action
                      _buildTaskActionButtons(task, isMobile),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTaskCardHeader(Map<String, dynamic> task, bool isMobile) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: task['type'] == 'Abonnement' 
                ? [const Color(0xFF10B981), const Color(0xFF059669)]
                : [const Color(0xFF8B5CF6), const Color(0xFF7C3AED)],
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            task['id'],
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
        const SizedBox(width: 12),
        _buildStatusChip(task['status']),
        const SizedBox(width: 12),
        _buildPriorityChip(task['priority']),
        if (!task['isRead']) ...[
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF10B981),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'NOUVEAU',
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
        const Spacer(),
        Text(
          task['assignedDate'],
          style: const TextStyle(
            color: Color(0xFF64748B),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildClientInfo(Map<String, dynamic> task, bool isMobile) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                task['clientName'],
                style: TextStyle(
                  fontSize: isMobile ? 16 : 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                ),
              ),
              SizedBox(height: isMobile ? 6 : 8),
              Row(
                children: [
                  Icon(Icons.phone_outlined, size: isMobile ? 14 : 16, color: const Color(0xFF64748B)),
                  const SizedBox(width: 6),
                  Text(
                    task['phone'],
                    style: TextStyle(
                      color: const Color(0xFF64748B),
                      fontSize: isMobile ? 13 : 14,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(Icons.location_on_outlined, size: isMobile ? 14 : 16, color: const Color(0xFF64748B)),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      task['address'],
                      style: TextStyle(
                        color: const Color(0xFF64748B),
                        fontSize: isMobile ? 13 : 14,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(width: isMobile ? 12 : 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 8 : 12,
                vertical: isMobile ? 4 : 6,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFF0FDF4),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFBBF7D0)),
              ),
              child: Text(
                task['zone'],
                style: TextStyle(
                  color: const Color(0xFF047857),
                  fontSize: isMobile ? 11 : 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SizedBox(height: isMobile ? 6 : 8),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 8 : 12,
                vertical: isMobile ? 4 : 6,
              ),
              decoration: BoxDecoration(
                color: task['serviceType'] == 'Woyofal' 
                  ? const Color(0xFFECFDF5) 
                  : const Color(0xFFFEF3C7),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: task['serviceType'] == 'Woyofal' 
                    ? const Color(0xFFBBF7D0) 
                    : const Color(0xFFFDE68A),
                ),
              ),
              child: Text(
                task['serviceType'],
                style: TextStyle(
                  color: task['serviceType'] == 'Woyofal' 
                    ? const Color(0xFF047857) 
                    : const Color(0xFF92400E),
                  fontSize: isMobile ? 11 : 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTaskActionButtons(Map<String, dynamic> task, bool isMobile) {
    if (isMobile) {
      return Column(
        children: [
          if (!task['isRead']) ...[
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _markAsRead(task),
                icon: const Icon(Icons.visibility_outlined, size: 16),
                label: const Text('Marquer comme lu'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _showCommentDialog(task),
                  icon: const Icon(Icons.comment_outlined, size: 16),
                  label: const Text('Commenter'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF10B981),
                    side: const BorderSide(color: Color(0xFF10B981)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _showStatusDialog(task),
                  icon: const Icon(Icons.edit_outlined, size: 16),
                  label: const Text('Statut'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF475569),
                    side: const BorderSide(color: Color(0xFFCBD5E1)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    } else {
      return Row(
        children: [
          if (!task['isRead']) ...[
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => _markAsRead(task),
                icon: const Icon(Icons.visibility_outlined, size: 18),
                label: const Text('Marquer comme lu'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => _showCommentDialog(task),
              icon: const Icon(Icons.comment_outlined, size: 18),
              label: const Text('Ajouter commentaire'),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF10B981),
                side: const BorderSide(color: Color(0xFF10B981)),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => _showStatusDialog(task),
              icon: const Icon(Icons.edit_outlined, size: 18),
              label: const Text('Changer statut'),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF475569),
                side: const BorderSide(color: Color(0xFFCBD5E1)),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),
        ],
      );
    }
  }

  Widget _buildStatusChip(String status) {
    Color color;
    Color bgColor;
    switch (status) {
      case 'Nouveau':
        color = const Color(0xFF10B981);
        bgColor = const Color(0xFFECFDF5);
        break;
      case 'En cours':
        color = const Color(0xFFF59E0B);
        bgColor = const Color(0xFFFEF3C7);
        break;
      case 'Terminé':
        color = const Color(0xFF10B981);
        bgColor = const Color(0xFFD1FAE5);
        break;
      default:
        color = const Color(0xFF64748B);
        bgColor = const Color(0xFFF1F5F9);
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildPriorityChip(String priority) {
    Color color = priority == 'Urgent' ? const Color(0xFFEF4444) : const Color(0xFF10B981);
    Color bgColor = priority == 'Urgent' ? const Color(0xFFFEE2E2) : const Color(0xFFD1FAE5);
    IconData icon = priority == 'Urgent' ? Icons.priority_high : Icons.low_priority;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            priority,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUrgentTaskCard(Map<String, dynamic> task, bool isMobile) {
    return Card(
      margin: EdgeInsets.only(bottom: isMobile ? 8 : 12),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
          border: Border.all(color: const Color(0xFFEF4444), width: 2),
        ),
        child: Padding(
          padding: EdgeInsets.all(isMobile ? 12 : 16),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(isMobile ? 10 : 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEE2E2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  task['type'] == 'Abonnement' ? Icons.person_add_outlined : Icons.report_problem_outlined,
                  color: const Color(0xFFEF4444),
                  size: isMobile ? 20 : 24,
                ),
              ),
              SizedBox(width: isMobile ? 12 : 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${task['id']} - ${task['clientName']}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: isMobile ? 14 : 16,
                        color: const Color(0xFF1E293B),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      task['zone'],
                      style: TextStyle(
                        color: const Color(0xFF64748B),
                        fontSize: isMobile ? 12 : 14,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 8 : 12,
                  vertical: isMobile ? 4 : 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEF4444),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'URGENT',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: isMobile ? 10 : 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecentActivity(bool isMobile) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
          border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
        ),
        child: Padding(
          padding: EdgeInsets.all(isMobile ? 16 : 20),
          child: Column(
            children: [
              _buildActivityItem(
                'Tâche ABN-001 marquée comme lue',
                'Il y a 1 heure',
                Icons.visibility_outlined,
                const Color(0xFF10B981),
                isMobile,
              ),
              Divider(color: const Color(0xFFE2E8F0), height: isMobile ? 16 : 24),
              _buildActivityItem(
                'Commentaire ajouté sur REC-001',
                'Il y a 2 heures',
                Icons.comment_outlined,
                const Color(0xFF3B82F6),
                isMobile,
              ),
              Divider(color: const Color(0xFFE2E8F0), height: isMobile ? 16 : 24),
              _buildActivityItem(
                'Statut REC-002 mis à jour',
                'Il y a 3 heures',
                Icons.edit_outlined,
                const Color(0xFFF59E0B),
                isMobile,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActivityItem(String title, String time, IconData icon, Color color, bool isMobile) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: isMobile ? 8 : 12),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(isMobile ? 8 : 10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: isMobile ? 16 : 18),
          ),
          SizedBox(width: isMobile ? 12 : 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: isMobile ? 13 : 14,
                    color: const Color(0xFF1E293B),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  time,
                  style: TextStyle(
                    color: const Color(0xFF64748B),
                    fontSize: isMobile ? 11 : 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Actions des boutons
  void _markAsRead(Map<String, dynamic> task) {
    setState(() {
      task['isRead'] = true;
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 8),
            Text('Tâche ${task['id']} marquée comme lue'),
          ],
        ),
        backgroundColor: const Color(0xFF10B981),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _showCommentDialog(Map<String, dynamic> task) {
    final commentController = TextEditingController(text: task['technicianComments']);
    bool needsMoreInfo = task['needsMoreInfo'];
    
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Row(
            children: [
              const Icon(Icons.comment_outlined, color: Color(0xFF10B981)),
              const SizedBox(width: 12),
              Text('Commentaire - ${task['id']}', style: const TextStyle(color: Color(0xFF1E293B))),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Client: ${task['clientName']}', style: const TextStyle(fontWeight: FontWeight.w600)),
                    Text('Type: ${task['type']}'),
                    Text('Zone: ${task['zone']}'),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: commentController,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: 'Votre commentaire',
                  hintText: 'Décrivez l\'état d\'avancement, les problèmes rencontrés...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: const Color(0xFFF0FDF4),
                ),
              ),
              const SizedBox(height: 16),
              CheckboxListTile(
                title: const Text('Demander plus d\'informations à l\'admin'),
                subtitle: const Text('Cochez si vous avez besoin de précisions'),
                value: needsMoreInfo,
                onChanged: (value) {
                  setDialogState(() {
                    needsMoreInfo = value ?? false;
                  });
                },
                activeColor: const Color(0xFF10B981),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler', style: TextStyle(color: Color(0xFF64748B))),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  task['technicianComments'] = commentController.text;
                  task['needsMoreInfo'] = needsMoreInfo;
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Commentaire ajouté pour ${task['id']}'),
                    backgroundColor: const Color(0xFF10B981),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF10B981),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text('Envoyer'),
            ),
          ],
        ),
      ),
    );
  }

  void _showStatusDialog(Map<String, dynamic> task) {
    String? selectedStatus = task['status'];
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.edit_outlined, color: Color(0xFF475569)),
            SizedBox(width: 12),
            Text('Modifier le statut', style: TextStyle(color: Color(0xFF1E293B))),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text('Tâche: ${task['id']}', style: const TextStyle(fontWeight: FontWeight.w600)),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: selectedStatus,
              decoration: InputDecoration(
                labelText: 'Nouveau statut',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: const Color(0xFFF0FDF4),
              ),
              items: ['Nouveau', 'En cours', 'Terminé']
                  .map((status) => DropdownMenuItem(
                        value: status,
                        child: Text(status),
                      ))
                  .toList(),
              onChanged: (value) => selectedStatus = value,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler', style: TextStyle(color: Color(0xFF64748B))),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                task['status'] = selectedStatus;
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Statut mis à jour: $selectedStatus'),
                  backgroundColor: const Color(0xFF10B981),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF10B981),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Modifier'),
          ),
        ],
      ),
    );
  }

  // Méthodes utilitaires pour les statistiques
  int _getNewTasksCount() {
    return _assignedTasks.where((task) => !task['isRead']).length;
  }

  int _getInProgressCount() {
    return _assignedTasks.where((task) => task['status'] == 'En cours').length;
  }

  int _getUrgentCount() {
    return _assignedTasks.where((task) => task['priority'] == 'Urgent').length;
  }

  int _getCompletedCount() {
    return _assignedTasks.where((task) => task['status'] == 'Terminé').length;
  }

  List<Map<String, dynamic>> _getUrgentTasks() {
    return _assignedTasks.where((task) => task['priority'] == 'Urgent').toList();
  }
}
