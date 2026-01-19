import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../widgets/login_required_widget.dart';
import 'login_screen.dart';
import 'register_screen.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: LoginRequiredWidget(
          message: 'Veuillez vous connecter pour afficher\nvos commandes.',
          onLogin: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const LoginScreen()),
            );
          },
          onRegister: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const RegisterScreen()),
            );
          },
        ),
      ),
    );
  }
}
