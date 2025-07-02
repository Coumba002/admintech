// import 'package:flutter/material.dart';
// import '../services/auth_service.dart';

// class LoginPage extends StatefulWidget {
//   final String role;
//   final VoidCallback onLoginSuccess;

//   const LoginPage({
//     super.key,
//     required this.role,
//     required this.onLoginSuccess,
//   });

//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage>
//     with SingleTickerProviderStateMixin {
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final _formKey = GlobalKey<FormState>();
  
//   bool _isLoading = false;
//   bool _obscurePassword = true;
//   String? _errorMessage;
  
//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       duration: const Duration(milliseconds: 1500),
//       vsync: this,
//     );
    
//     _fadeAnimation = Tween<double>(
//       begin: 0.0,
//       end: 1.0,
//     ).animate(CurvedAnimation(
//       parent: _animationController,
//       curve: Curves.easeInOut,
//     ));
    
//     _slideAnimation = Tween<Offset>(
//       begin: const Offset(0, 0.5),
//       end: Offset.zero,
//     ).animate(CurvedAnimation(
//       parent: _animationController,
//       curve: Curves.easeOutCubic,
//     ));
    
//     _animationController.forward();
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     _emailController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   Future<void> _login() async {
//     if (!_formKey.currentState!.validate()) return;

//     setState(() {
//       _isLoading = true;
//       _errorMessage = null;
//     });

//     final email = _emailController.text.trim();
//     final password = _passwordController.text.trim();

//     final result = await AuthService.login(email, password, role: widget.role);

//     setState(() {
//       _isLoading = false;
//     });

//     if (result['success'] == true) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Row(
//             children: [
//               const Icon(Icons.check_circle, color: Colors.white),
//               const SizedBox(width: 8),
//               Text(result['message'] ?? 'Connexion réussie'),
//             ],
//           ),
//           backgroundColor: const Color(0xFF16A34A),
//           behavior: SnackBarBehavior.floating,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//           duration: const Duration(seconds: 2),
//         ),
//       );
//       await Future.delayed(const Duration(seconds: 1));
//       widget.onLoginSuccess();
//     } else {
//       setState(() {
//         _errorMessage = result['message'] ?? 'Email ou mot de passe incorrect';
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final isTablet = size.width > 600;
//     final isDesktop = size.width > 1200;

//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               Color(0xFFDC2626), // Rouge SENELEC
//               Color(0xFFB91C1C), // Rouge foncé
//               Color(0xFF7F1D1D), // Rouge très foncé
//             ],
//           ),
//         ),
//         child: SafeArea(
//           child: LayoutBuilder(
//             builder: (context, constraints) {
//               return Center(
//                 child: SingleChildScrollView(
//                   padding: EdgeInsets.symmetric(
//                     horizontal: isDesktop ? 0 : 24,
//                     vertical: 24,
//                   ),
//                   child: ConstrainedBox(
//                     constraints: BoxConstraints(
//                       maxWidth: isDesktop ? 1000 : double.infinity,
//                     ),
//                     child: isDesktop
//                         ? _buildDesktopLayout()
//                         : _buildMobileLayout(),
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildDesktopLayout() {
//     return FadeTransition(
//       opacity: _fadeAnimation,
//       child: Card(
//         elevation: 20,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//         child: Container(
//           height: 600,
//           child: Row(
//             children: [
//               // Section gauche - Branding
//               Expanded(
//                 flex: 1,
//                 child: Container(
//                   decoration: BoxDecoration(
//                     gradient: const LinearGradient(
//                       begin: Alignment.topCenter,
//                       end: Alignment.bottomCenter,
//                       colors: [
//                         Color(0xFFDC2626),
//                         Color(0xFFB91C1C),
//                       ],
//                     ),
//                     borderRadius: const BorderRadius.only(
//                       topLeft: Radius.circular(20),
//                       bottomLeft: Radius.circular(20),
//                     ),
//                   ),
//                   child: _buildBrandingSection(),
//                 ),
//               ),
//               // Section droite - Formulaire
//               Expanded(
//                 flex: 1,
//                 child: Container(
//                   padding: const EdgeInsets.all(48),
//                   child: _buildLoginForm(),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildMobileLayout() {
//     return SlideTransition(
//       position: _slideAnimation,
//       child: FadeTransition(
//         opacity: _fadeAnimation,
//         child: Card(
//           elevation: 15,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//           margin: const EdgeInsets.symmetric(horizontal: 8),
//           child: Container(
//             padding: const EdgeInsets.all(32),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 _buildMobileBranding(),
//                 const SizedBox(height: 32),
//                 _buildLoginForm(),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildBrandingSection() {
//     return Padding(
//       padding: const EdgeInsets.all(48),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           // Logo SENELEC
//           Container(
//             width: 120,
//             height: 120,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(30),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.2),
//                   blurRadius: 20,
//                   offset: const Offset(0, 10),
//                 ),
//               ],
//             ),
//             child: const Center(
//               child: Text(
//                 'SENELEC',
//                 style: TextStyle(
//                   color: Color(0xFFDC2626),
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ),
          
//           const SizedBox(height: 32),
          
//           const Text(
//             'Bienvenue',
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 32,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
          
//           const SizedBox(height: 16),
          
//           const Text(
//             'Connectez-vous pour accéder à votre espace de travail',
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               color: Colors.white70,
//               fontSize: 16,
//               height: 1.5,
//             ),
//           ),
          
//           const SizedBox(height: 32),
          
//           // Illustration décorative
//           Container(
//             width: 200,
//             height: 150,
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: const Icon(
//               Icons.electrical_services,
//               size: 80,
//               color: Colors.white70,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildMobileBranding() {
//     return Column(
//       children: [
//         // Logo SENELEC mobile
//         Container(
//           width: 80,
//           height: 80,
//           decoration: BoxDecoration(
//             gradient: const LinearGradient(
//               colors: [Color(0xFFDC2626), Color(0xFFB91C1C)],
//             ),
//             borderRadius: BorderRadius.circular(20),
//             boxShadow: [
//               BoxShadow(
//                 color: const Color(0xFFDC2626).withOpacity(0.3),
//                 blurRadius: 15,
//                 offset: const Offset(0, 5),
//               ),
//             ],
//           ),
//           child: const Center(
//             child: Text(
//               'S',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 32,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//         ),
        
//         const SizedBox(height: 24),
        
//         Text(
//           widget.role == 'admin' ? 'Administration' : 'Technicien',
//           style: TextStyle(
//             color: Colors.grey[800],
//             fontSize: 24,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
        
//         const SizedBox(height: 8),
        
//         Text(
//           'SENELEC',
//           style: TextStyle(
//             color: Colors.grey[600],
//             fontSize: 16,
//             letterSpacing: 2,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildLoginForm() {
//     return Form(
//       key: _formKey,
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           Text(
//             'Connexion',
//             style: TextStyle(
//               fontSize: 28,
//               fontWeight: FontWeight.bold,
//               color: Colors.grey[800],
//             ),
//             textAlign: TextAlign.center,
//           ),
          
//           const SizedBox(height: 8),
          
//           Text(
//             widget.role == 'admin'
//                 ? 'Accès Administrateur'
//                 : 'Accès Technicien',
//             style: TextStyle(
//               fontSize: 16,
//               color: Colors.grey[600],
//             ),
//             textAlign: TextAlign.center,
//           ),
          
//           const SizedBox(height: 32),
          
//           // Champ Email
//           TextFormField(
//             controller: _emailController,
//             keyboardType: TextInputType.emailAddress,
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Veuillez saisir votre email';
//               }
//               if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
//                 return 'Format d\'email invalide';
//               }
//               return null;
//             },
//             decoration: InputDecoration(
//               labelText: 'Adresse email',
//               hintText: 'exemple@senelec.sn',
//               prefixIcon: const Icon(Icons.email_outlined),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: BorderSide(color: Colors.grey[300]!),
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: const BorderSide(color: Color(0xFFDC2626), width: 2),
//               ),
//               errorBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: const BorderSide(color: Colors.red, width: 2),
//               ),
//               filled: true,
//               fillColor: Colors.grey[50],
//             ),
//           ),
          
//           const SizedBox(height: 20),
          
//           // Champ Mot de passe
//           TextFormField(
//             controller: _passwordController,
//             obscureText: _obscurePassword,
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Veuillez saisir votre mot de passe';
//               }
//               if (value.length < 6) {
//                 return 'Le mot de passe doit contenir au moins 6 caractères';
//               }
//               return null;
//             },
//             decoration: InputDecoration(
//               labelText: 'Mot de passe',
//               hintText: 'Votre mot de passe',
//               prefixIcon: const Icon(Icons.lock_outline),
//               suffixIcon: IconButton(
//                 icon: Icon(
//                   _obscurePassword ? Icons.visibility_off : Icons.visibility,
//                   color: Colors.grey[600],
//                 ),
//                 onPressed: () {
//                   setState(() {
//                     _obscurePassword = !_obscurePassword;
//                   });
//                 },
//               ),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: BorderSide(color: Colors.grey[300]!),
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: const BorderSide(color: Color(0xFFDC2626), width: 2),
//               ),
//               errorBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: const BorderSide(color: Colors.red, width: 2),
//               ),
//               filled: true,
//               fillColor: Colors.grey[50],
//             ),
//           ),
          
//           const SizedBox(height: 16),
          
//           // Message d'erreur
//           if (_errorMessage != null)
//             Container(
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 color: Colors.red[50],
//                 borderRadius: BorderRadius.circular(8),
//                 border: Border.all(color: Colors.red[200]!),
//               ),
//               child: Row(
//                 children: [
//                   Icon(Icons.error_outline, color: Colors.red[700], size: 20),
//                   const SizedBox(width: 8),
//                   Expanded(
//                     child: Text(
//                       _errorMessage!,
//                       style: TextStyle(
//                         color: Colors.red[700],
//                         fontSize: 14,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
          
//           const SizedBox(height: 24),
          
//           // Bouton de connexion
//           SizedBox(
//             height: 56,
//             child: ElevatedButton(
//               onPressed: _isLoading ? null : _login,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xFFDC2626),
//                 foregroundColor: Colors.white,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 elevation: 3,
//                 shadowColor: const Color(0xFFDC2626).withOpacity(0.3),
//               ),
//               child: _isLoading
//                   ? const Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         SizedBox(
//                           width: 20,
//                           height: 20,
//                           child: CircularProgressIndicator(
//                             strokeWidth: 2,
//                             valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
//                           ),
//                         ),
//                         SizedBox(width: 12),
//                         Text('Connexion en cours...'),
//                       ],
//                     )
//                   : Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         const Icon(Icons.login, size: 20),
//                         const SizedBox(width: 8),
//                         const Text(
//                           'Se connecter',
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),
//             ),
//           ),
          
//           const SizedBox(height: 24),
          
//           // Lien mot de passe oublié
//           TextButton(
//             onPressed: () {
//               // TODO: Implémenter la récupération de mot de passe
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(
//                   content: Text('Fonctionnalité à venir'),
//                   behavior: SnackBarBehavior.floating,
//                 ),
//               );
//             },
//             child: Text(
//               'Mot de passe oublié ?',
//               style: TextStyle(
//                 color: Colors.grey[600],
//                 fontSize: 14,
//               ),
//             ),
//           ),
          
//           const SizedBox(height: 16),
          
//           // Informations de contact
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: Colors.blue[50],
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(color: Colors.blue[200]!),
//             ),
//             child: Column(
//               children: [
//                 Row(
//                   children: [
//                     Icon(Icons.info_outline, color: Colors.blue[700], size: 20),
//                     const SizedBox(width: 8),
//                     Text(
//                       'Besoin d\'aide ?',
//                       style: TextStyle(
//                         color: Colors.blue[700],
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   'Contactez le support technique SENELEC',
//                   style: TextStyle(
//                     color: Colors.blue[600],
//                     fontSize: 12,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }