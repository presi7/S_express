import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:senegal_express/core/constants/app_colors.dart';
import 'package:senegal_express/shared/widgets/custom_button.dart';

class BecomeDriverScreen extends StatelessWidget {
  const BecomeDriverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Devenir chauffeur',
          style: TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              
              // Illustration
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.directions_car,
                  size: 100,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 32),

              const Text(
                'Rejoignez notre équipe de chauffeurs',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 16),

              const Text(
                'Devenez chauffeur partenaire et gagnez de l\'argent en transportant des passagers à travers le Sénégal.',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 32),

              // Avantages
              _buildAdvantage(
                icon: Icons.attach_money,
                title: 'Gains flexibles',
                description: 'Gagnez selon vos disponibilités',
              ),
              const SizedBox(height: 16),
              _buildAdvantage(
                icon: Icons.schedule,
                title: 'Horaires libres',
                description: 'Travaillez quand vous voulez',
              ),
              const SizedBox(height: 16),
              _buildAdvantage(
                icon: Icons.support_agent,
                title: 'Support 24/7',
                description: 'Assistance disponible à tout moment',
              ),
              const SizedBox(height: 40),

              CustomButton(
                text: 'Postuler maintenant',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Formulaire de candidature à venir'),
                    ),
                  );
                },
                isLoading: false,
                icon: Icons.send,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAdvantage({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: AppColors.primary,
            size: 28,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

