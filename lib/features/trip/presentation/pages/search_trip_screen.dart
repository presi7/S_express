import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:senegal_express/core/constants/app_colors.dart';
import 'package:senegal_express/core/constants/app_strings.dart';
import 'package:senegal_express/shared/widgets/custom_button.dart';

class SearchTripScreen extends StatefulWidget {
  const SearchTripScreen({super.key});

  @override
  State<SearchTripScreen> createState() => _SearchTripScreenState();
}

class _SearchTripScreenState extends State<SearchTripScreen> {
  String? _departure;
  String? _destination;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Rechercher un trajet',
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
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              
              // Champ départ
              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: 'De',
                  prefixIcon: const Icon(Icons.location_on, color: AppColors.primary),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                value: _departure,
                items: AppStrings.regions.map((region) {
                  return DropdownMenuItem(
                    value: region,
                    child: Text(region),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _departure = value;
                  });
                },
              ),
              const SizedBox(height: 24),

              // Champ destination
              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: 'À',
                  prefixIcon: const Icon(Icons.location_on, color: AppColors.secondary),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                value: _destination,
                items: AppStrings.regions.map((region) {
                  return DropdownMenuItem(
                    value: region,
                    child: Text(region),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _destination = value;
                  });
                },
              ),
              const Spacer(),

              CustomButton(
                text: 'Rechercher',
                onPressed: (_departure != null && _destination != null)
                    ? () {
                        context.push('/vehicle-selection');
                      }
                    : null,
                isLoading: false,
                icon: Icons.search,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

