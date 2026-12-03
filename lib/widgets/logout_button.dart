import 'package:flutter/material.dart';
import '../services/auth_service.dart';

/// Bouton « Se déconnecter » affiché dans l'en-tête des tableaux de bord.
class LogoutButton extends StatelessWidget {
  final Color color;
  const LogoutButton({super.key, this.color = const Color(0xFF4B5563)});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Se déconnecter',
      icon: Icon(Icons.logout_rounded, color: color),
      onPressed: () async {
        await AuthService.logout();
        if (!context.mounted) return;
        Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
      },
    );
  }
}
