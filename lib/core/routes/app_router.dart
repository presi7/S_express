import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Import des écrans
import '../../features/auth/presentation/pages/splash_sreen.dart';
import '../../features/auth/presentation/pages/home_screen.dart';
import '../../features/auth/presentation/pages/login_screen.dart';
import '../../features/auth/presentation/pages/register_screen.dart';
import '../../features/trip/presentation/pages/search_trip_screen.dart';
import '../../features/trip/presentation/pages/vehicle_selection_screen.dart';
import '../../features/trip/presentation/pages/booking_summary_screen.dart';
import '../../features/trip/presentation/pages/trip_history_screen.dart';
import '../../features/trip/presentation/pages/driver_tracking_screen.dart';
import '../../features/payment/presentation/pages/payment_screen.dart';
import '../../features/profile/presentation/pages/profile_screen.dart';
import '../../features/driver/presentation/pages/become_driver_screen.dart';

/// Provider pour le router
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,

    // Gestion des erreurs
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Page non trouvée: ${state.uri}'),
      ),
    ),

    routes: [
      // Écran de splash
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),

      // Écran d'accueil
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),

      // Authentification
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),

      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),

      // Réservation
      GoRoute(
        path: '/search-trip',
        name: 'search_trip',
        builder: (context, state) => const SearchTripScreen(),
      ),

      GoRoute(
        path: '/vehicle-selection',
        name: 'vehicle_selection',
        builder: (context, state) => const VehicleSelectionScreen(),
      ),

      GoRoute(
        path: '/booking-summary',
        name: 'booking_summary',
        builder: (context, state) => const BookingSummaryScreen(),
      ),

      // Paiement
      GoRoute(
        path: '/payment',
        name: 'payment',
        builder: (context, state) => const PaymentScreen(),
      ),

      // Suivi
      GoRoute(
        path: '/driver-tracking',
        name: 'driver_tracking',
        builder: (context, state) => const DriverTrackingScreen(),
      ),

      // Profil
      GoRoute(
        path: '/profile',
        name: 'profile',
        builder: (context, state) => const ProfileScreen(),
      ),

      GoRoute(
        path: '/trip-history',
        name: 'trip_history',
        builder: (context, state) => const TripHistoryScreen(),
      ),

      // Devenir chauffeur
      GoRoute(
        path: '/become-driver',
        name: 'become_driver',
        builder: (context, state) => const BecomeDriverScreen(),
      ),
    ],
  );
});

/// Extension pour faciliter la navigation
extension GoRouterExtension on BuildContext {
  /// Navigation simple
  void goToHome() => go('/home');
  void goToLogin() => go('/login');
  void goToRegister() => go('/register');
  void goToSearchTrip() => go('/search-trip');
  void goToProfile() => go('/profile');
  void goToBecomeDriver() => go('/become-driver');

  /// Navigation avec retour
  void pushLogin() => push('/login');
  void pushRegister() => push('/register');
  void pushSearchTrip() => push('/search-trip');
  void pushPayment() => push('/payment');
  void pushDriverTracking() => push('/driver-tracking');
  void pushProfile() => push('/profile');
  void pushTripHistory() => push('/trip-history');
  void pushBecomeDriver() => push('/become-driver');

  /// Retour
  void goBack() => pop();
}