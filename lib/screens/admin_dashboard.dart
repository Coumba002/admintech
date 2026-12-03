import 'package:flutter/material.dart';
import '../widgets/logout_button.dart';

class AdminDashboard extends StatefulWidget {
  @override
  _AdminDashboardState createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  // Données simulées pour les demandes d'abonnements
  List<Map<String, dynamic>> _subscriptionRequests = [
    {
      'id': 'ABN-001',
      'clientName': 'Amadou Diallo',
      'phone': '77 123 45 67',
      'address': 'Dakar, Plateau',
      'zone': 'Dakar Centre',
      'type': 'Woyofal',
      'status': 'Nouveau',
      'priority': 'Normal',
      'date': '2025-01-15',
      'assignedTechnician': null,
      'description': 'Demande d\'abonnement électrique pour nouveau logement',
    },
    {
      'id': 'ABN-002',
      'clientName': 'Fatou Sall',
      'phone': '76 987 65 43',
      'address': 'Thiès, Cité Millionnaire',
      'zone': 'Thiès',
      'type': 'Classique',
      'status': 'Assigné',
      'priority': 'Urgent',
      'date': '2025-01-14',
      'assignedTechnician': 'Moussa Ba',
      'description': 'Abonnement urgent pour commerce',
    },
  ];

  // Données simulées pour les réclamations
  List<Map<String, dynamic>> _complaints = [
    {
      'id': 'REC-001',
      'clientName': 'Ousmane Ndiaye',
      'phone': '78 456 78 90',
      'address': 'Saint-Louis, Sor',
      'zone': 'Saint-Louis',
      'type': 'Coupure fréquente',
      'status': 'Nouveau',
      'priority': 'Urgent',
      'date': '2025-01-16',
      'assignedTechnician': null,
      'description': 'Coupures répétées depuis 3 jours dans le quartier',
    },
    {
      'id': 'REC-002',
      'clientName': 'Awa Diop',
      'phone': '77 321 54 87',
      'address': 'Kaolack, Médina',
      'zone': 'Kaolack',
      'type': 'Problème compteur',
      'status': 'En cours',
      'priority': 'Normal',
      'date': '2025-01-15',
      'assignedTechnician': 'Ibrahima Fall',
      'description': 'Compteur défaillant, affichage incorrect',
    },
  ];

  // Liste des techniciens par zone
  Map<String, List<String>> _technicians = {
    'Dakar Centre': ['Mamadou Diop', 'Aminata Sy', 'Cheikh Ndiaye'],
    'Dakar Banlieue': ['Fatou Ba', 'Omar Seck'],
    'Thiès': ['Moussa Ba', 'Aissatou Diallo'],
    'Saint-Louis': ['Abdou Kane', 'Mariama Sow'],
    'Kaolack': ['Ibrahima Fall', 'Ndeye Diarra'],
    'Ziguinchor': ['Lamine Cissé', 'Binta Camara'],
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _buildHeader(),
          _buildTabBar(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildDashboardTab(),
                _buildSubscriptionsTab(),
                _buildComplaintsTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 2,
      title: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFDC2626), Color(0xFFB91C1C)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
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
          SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'SENELEC',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Administration',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        Stack(
          children: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.notifications_outlined, color: Colors.grey[600]),
            ),
            Positioned(
              right: 8,
              top: 8,
              child: Container(
                padding: EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: Color(0xFFDC2626),
                  borderRadius: BorderRadius.circular(10),
                ),
                constraints: BoxConstraints(minWidth: 16, minHeight: 16),
                child: Text(
                  '${_getNewRequestsCount()}',
                  style: TextStyle(color: Colors.white, fontSize: 10),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: Color(0xFFFEF2F2),
                child: Text(
                  'AD',
                  style: TextStyle(
                    color: Color(0xFFDC2626),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(width: 8),
              Text(
                'ADMIN',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        const LogoutButton(color: Color(0xFFDC2626)),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 3,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Gestion Administrative SENELEC',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.grey[900],
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Attribution et suivi des demandes d\'abonnements et réclamations',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      color: Colors.white,
      child: TabBar(
        controller: _tabController,
        labelColor: Colors.white,
        unselectedLabelColor: Colors.grey[600],
        indicator: BoxDecoration(
          color: Color(0xFFDC2626),
          borderRadius: BorderRadius.circular(8),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        tabs: [
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.dashboard, size: 18),
                SizedBox(width: 8),
                Text('Tableau de Bord'),
              ],
            ),
          ),
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.person_add, size: 18),
                SizedBox(width: 8),
                Text('Abonnements'),
                if (_getNewSubscriptionsCount() > 0)
                  Container(
                    margin: EdgeInsets.only(left: 4),
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '${_getNewSubscriptionsCount()}',
                      style: TextStyle(fontSize: 10, color: Colors.white),
                    ),
                  ),
              ],
            ),
          ),
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.report_problem, size: 18),
                SizedBox(width: 8),
                Text('Réclamations'),
                if (_getNewComplaintsCount() > 0)
                  Container(
                    margin: EdgeInsets.only(left: 4),
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '${_getNewComplaintsCount()}',
                      style: TextStyle(fontSize: 10, color: Colors.white),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Statistiques
          LayoutBuilder(
            builder: (context, constraints) {
              int crossAxisCount = constraints.maxWidth > 800 ? 4 : 2;
              return GridView.count(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.2,
                children: [
                  _buildStatCard(
                    'Nouvelles Demandes',
                    '${_getNewRequestsCount()}',
                    Icons.fiber_new,
                    Color(0xFFDC2626),
                  ),
                  _buildStatCard(
                    'En Cours',
                    '${_getInProgressCount()}',
                    Icons.pending,
                    Color(0xFFEAB308),
                  ),
                  _buildStatCard(
                    'Assignées',
                    '${_getAssignedCount()}',
                    Icons.assignment_ind,
                    Color(0xFF2563EB),
                  ),
                  _buildStatCard(
                    'Résolues',
                    '${_getResolvedCount()}',
                    Icons.check_circle,
                    Color(0xFF16A34A),
                  ),
                ],
              );
            },
          ),
          
          SizedBox(height: 32),
          
          // Demandes urgentes
          Text(
            'Demandes Urgentes',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey[900],
            ),
          ),
          SizedBox(height: 16),
          
          ..._getUrgentRequests().map((request) => _buildUrgentRequestCard(request)),
          
          SizedBox(height: 32),
          
          // Activité récente
          Text(
            'Activité Récente',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey[900],
            ),
          ),
          SizedBox(height: 16),
          
          _buildRecentActivity(),
        ],
      ),
    );
  }

  Widget _buildSubscriptionsTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Demandes d\'Abonnements',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[900],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Color(0xFFDC2626),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${_subscriptionRequests.length} demandes',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          
          SizedBox(height: 24),
          
          // Filtres
          _buildFilters(),
          
          SizedBox(height: 16),
          
          // Liste des demandes d'abonnements
          ..._subscriptionRequests.map((request) => _buildRequestCard(request, true)),
        ],
      ),
    );
  }

  Widget _buildComplaintsTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Réclamations',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[900],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Color(0xFFDC2626),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${_complaints.length} réclamations',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          
          SizedBox(height: 24),
          
          // Filtres
          _buildFilters(),
          
          SizedBox(height: 16),
          
          // Liste des réclamations
          ..._complaints.map((complaint) => _buildRequestCard(complaint, false)),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [color.withOpacity(0.1), Colors.white],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 32),
            SizedBox(height: 12),
            Text(
              value,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            SizedBox(height: 4),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRequestCard(Map<String, dynamic> request, bool isSubscription) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: isSubscription ? Color(0xFF2563EB) : Color(0xFFDC2626),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    request['id'],
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                SizedBox(width: 8),
                _buildStatusChip(request['status']),
                SizedBox(width: 8),
                _buildPriorityChip(request['priority']),
                Spacer(),
                Text(
                  request['date'],
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 12),
            
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        request['clientName'],
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[900],
                        ),
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.phone, size: 16, color: Colors.grey[600]),
                          SizedBox(width: 4),
                          Text(
                            request['phone'],
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                        ],
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                          SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              request['address'],
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.blue[200]!),
                      ),
                      child: Text(
                        request['zone'],
                        style: TextStyle(
                          color: Colors.blue[700],
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    if (isSubscription) ...[
                      SizedBox(height: 4),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: request['type'] == 'Woyofal' 
                            ? Colors.green[50] 
                            : Colors.orange[50],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: request['type'] == 'Woyofal' 
                              ? Colors.green[200]! 
                              : Colors.orange[200]!,
                          ),
                        ),
                        child: Text(
                          request['type'],
                          style: TextStyle(
                            color: request['type'] == 'Woyofal' 
                              ? Colors.green[700] 
                              : Colors.orange[700],
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
            
            SizedBox(height: 12),
            
            Text(
              request['description'],
              style: TextStyle(
                color: Colors.grey[700],
                fontSize: 14,
              ),
            ),
            
            if (request['assignedTechnician'] != null) ...[
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.green[200]!),
                ),
                child: Row(
                  children: [
                    Icon(Icons.person, color: Colors.green[700], size: 16),
                    SizedBox(width: 8),
                    Text(
                      'Assigné à: ${request['assignedTechnician']}',
                      style: TextStyle(
                        color: Colors.green[700],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            
            SizedBox(height: 16),
            
            Row(
              children: [
                if (request['status'] == 'Nouveau') ...[
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _showAssignDialog(request, isSubscription),
                      icon: Icon(Icons.assignment_ind),
                      label: Text('Assigner'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF2563EB),
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                ],
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _showStatusDialog(request, isSubscription),
                    icon: Icon(Icons.edit),
                    label: Text('Modifier Statut'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Color(0xFFDC2626),
                      side: BorderSide(color: Color(0xFFDC2626)),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _showPriorityDialog(request, isSubscription),
                    icon: Icon(Icons.priority_high),
                    label: Text('Priorité'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.orange[700],
                      side: BorderSide(color: Colors.orange[300]!),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip(String status) {
    Color color;
    switch (status) {
      case 'Nouveau':
        color = Color(0xFFDC2626);
        break;
      case 'Assigné':
        color = Color(0xFF2563EB);
        break;
      case 'En cours':
        color = Color(0xFFEAB308);
        break;
      case 'Résolu':
        color = Color(0xFF16A34A);
        break;
      default:
        color = Colors.grey;
    }
    
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildPriorityChip(String priority) {
    Color color = priority == 'Urgent' ? Color(0xFFDC2626) : Color(0xFF16A34A);
    IconData icon = priority == 'Urgent' ? Icons.priority_high : Icons.low_priority;
    
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          SizedBox(width: 4),
          Text(
            priority,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth > 600) {
              return Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        labelText: 'Rechercher',
                        hintText: 'Nom, téléphone, ID...',
                        prefixIcon: Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  DropdownButton<String>(
                    value: 'Tous les statuts',
                    items: [
                      'Tous les statuts',
                      'Nouveau',
                      'Assigné',
                      'En cours',
                      'Résolu'
                    ].map((status) => DropdownMenuItem(
                      value: status,
                      child: Text(status),
                    )).toList(),
                    onChanged: (value) {},
                  ),
                  SizedBox(width: 16),
                  DropdownButton<String>(
                    value: 'Toutes priorités',
                    items: [
                      'Toutes priorités',
                      'Urgent',
                      'Normal'
                    ].map((priority) => DropdownMenuItem(
                      value: priority,
                      child: Text(priority),
                    )).toList(),
                    onChanged: (value) {},
                  ),
                ],
              );
            } else {
              return Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'Rechercher',
                      hintText: 'Nom, téléphone, ID...',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: 'Tous les statuts',
                          decoration: InputDecoration(
                            labelText: 'Statut',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          items: [
                            'Tous les statuts',
                            'Nouveau',
                            'Assigné',
                            'En cours',
                            'Résolu'
                          ].map((status) => DropdownMenuItem(
                            value: status,
                            child: Text(status),
                          )).toList(),
                          onChanged: (value) {},
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: 'Toutes priorités',
                          decoration: InputDecoration(
                            labelText: 'Priorité',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          items: [
                            'Toutes priorités',
                            'Urgent',
                            'Normal'
                          ].map((priority) => DropdownMenuItem(
                            value: priority,
                            child: Text(priority),
                          )).toList(),
                          onChanged: (value) {},
                        ),
                      ),
                    ],
                  ),
                ],
              );
            }
          },
        ),
      ),
    );
  }

  Widget _buildUrgentRequestCard(Map<String, dynamic> request) {
    bool isSubscription = request['id'].startsWith('ABN');
    
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Color(0xFFDC2626), width: 2),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Color(0xFFDC2626),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                isSubscription ? Icons.person_add : Icons.report_problem,
                color: Colors.white,
                size: 20,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${request['id']} - ${request['clientName']}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    request['zone'],
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Color(0xFFDC2626),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'URGENT',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentActivity() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            _buildActivityItem(
              'ABN-002 assigné à Moussa Ba',
              'Il y a 2 heures',
              Icons.assignment_ind,
              Color(0xFF2563EB),
            ),
            Divider(),
            _buildActivityItem(
              'REC-001 marqué comme urgent',
              'Il y a 3 heures',
              Icons.priority_high,
              Color(0xFFDC2626),
            ),
            Divider(),
            _buildActivityItem(
              'REC-002 en cours de traitement',
              'Il y a 5 heures',
              Icons.pending,
              Color(0xFFEAB308),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityItem(String title, String time, IconData icon, Color color) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 16),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
                Text(
                  time,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showAssignDialog(Map<String, dynamic> request, bool isSubscription) {
    String? selectedTechnician;
    String zone = request['zone'];
    List<String> availableTechnicians = _technicians[zone] ?? [];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Assigner un technicien'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Requête: ${request['id']}'),
            Text('Client: ${request['clientName']}'),
            Text('Zone: $zone'),
            SizedBox(height: 16),
            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                labelText: 'Technicien disponible',
                border: OutlineInputBorder(),
              ),
              items: availableTechnicians.map((tech) => DropdownMenuItem(
                value: tech,
                child: Text(tech),
              )).toList(),
              onChanged: (value) => selectedTechnician = value,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              if (selectedTechnician != null) {
                setState(() {
                  request['assignedTechnician'] = selectedTechnician;
                  request['status'] = 'Assigné';
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Requête assignée à $selectedTechnician'),
                    backgroundColor: Color(0xFF16A34A),
                  ),
                );
              }
            },
            child: Text('Assigner'),
          ),
        ],
      ),
    );
  }

  void _showStatusDialog(Map<String, dynamic> request, bool isSubscription) {
    String? selectedStatus = request['status'];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Modifier le statut'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Requête: ${request['id']}'),
            SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: selectedStatus,
              decoration: InputDecoration(
                labelText: 'Nouveau statut',
                border: OutlineInputBorder(),
              ),
              items: ['Nouveau', 'Assigné', 'En cours', 'Résolu']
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
            child: Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                request['status'] = selectedStatus;
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Statut mis à jour: $selectedStatus'),
                  backgroundColor: Color(0xFF16A34A),
                ),
              );
            },
            child: Text('Modifier'),
          ),
        ],
      ),
    );
  }

  void _showPriorityDialog(Map<String, dynamic> request, bool isSubscription) {
    String? selectedPriority = request['priority'];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Modifier la priorité'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Requête: ${request['id']}'),
            SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: selectedPriority,
              decoration: InputDecoration(
                labelText: 'Niveau de priorité',
                border: OutlineInputBorder(),
              ),
              items: ['Normal', 'Urgent']
                  .map((priority) => DropdownMenuItem(
                        value: priority,
                        child: Row(
                          children: [
                            Icon(
                              priority == 'Urgent' ? Icons.priority_high : Icons.low_priority,
                              color: priority == 'Urgent' ? Colors.red : Colors.green,
                              size: 16,
                            ),
                            SizedBox(width: 8),
                            Text(priority),
                          ],
                        ),
                      ))
                  .toList(),
              onChanged: (value) => selectedPriority = value,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                request['priority'] = selectedPriority;
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Priorité mise à jour: $selectedPriority'),
                  backgroundColor: Color(0xFF16A34A),
                ),
              );
            },
            child: Text('Modifier'),
          ),
        ],
      ),
    );
  }

  // Méthodes utilitaires pour les statistiques
  int _getNewRequestsCount() {
    return _subscriptionRequests.where((r) => r['status'] == 'Nouveau').length +
           _complaints.where((r) => r['status'] == 'Nouveau').length;
  }

  int _getNewSubscriptionsCount() {
    return _subscriptionRequests.where((r) => r['status'] == 'Nouveau').length;
  }

  int _getNewComplaintsCount() {
    return _complaints.where((r) => r['status'] == 'Nouveau').length;
  }

  int _getInProgressCount() {
    return _subscriptionRequests.where((r) => r['status'] == 'En cours').length +
           _complaints.where((r) => r['status'] == 'En cours').length;
  }

  int _getAssignedCount() {
    return _subscriptionRequests.where((r) => r['status'] == 'Assigné').length +
           _complaints.where((r) => r['status'] == 'Assigné').length;
  }

  int _getResolvedCount() {
    return _subscriptionRequests.where((r) => r['status'] == 'Résolu').length +
           _complaints.where((r) => r['status'] == 'Résolu').length;
  }

  List<Map<String, dynamic>> _getUrgentRequests() {
    List<Map<String, dynamic>> urgent = [];
    urgent.addAll(_subscriptionRequests.where((r) => r['priority'] == 'Urgent'));
    urgent.addAll(_complaints.where((r) => r['priority'] == 'Urgent'));
    return urgent;
  }
}