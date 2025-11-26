import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:senegal_express/core/constants/app_colors.dart';

class DriverTrackingScreen extends StatefulWidget {
  const DriverTrackingScreen({super.key});

  @override
  State<DriverTrackingScreen> createState() => _DriverTrackingScreenState();
}

class _DriverTrackingScreenState extends State<DriverTrackingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Suivi chauffeur',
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
        child: Column(
          children: [
            // Carte avec position du chauffeur
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surfaceGrey,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.divider,
                    width: 2,
                  ),
                ),
                child: Stack(
                  children: [
                    // Carte du Sénégal stylisée
                    Center(
                      child: CustomPaint(
                        size: Size.infinite,
                        painter: TrackingMapPainter(),
                      ),
                    ),
                    // Point de départ (Dakar)
                    Positioned(
                      top: 150,
                      left: 100,
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primary.withOpacity(0.5),
                                  blurRadius: 10,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.location_on,
                              color: Colors.white,
                              size: 30,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'Dakar',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Point de destination (Saint-Louis)
                    Positioned(
                      top: 80,
                      right: 80,
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.secondary,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.secondary.withOpacity(0.5),
                                  blurRadius: 10,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.flag,
                              color: Colors.white,
                              size: 30,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.secondary,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'Saint-Louis',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Position actuelle du chauffeur (en mouvement)
                    Positioned(
                      top: 120,
                      left: 150,
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColors.success,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.success.withOpacity(0.5),
                                  blurRadius: 15,
                                  spreadRadius: 3,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.directions_car,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.success,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: const Text(
                              'En route',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Ligne de trajet
                    Positioned.fill(
                      child: CustomPaint(
                        painter: RoutePainter(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Informations du trajet
            Container(
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Informations du trajet',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.person, color: AppColors.primary, size: 20),
                      const SizedBox(width: 8),
                      const Text(
                        'Chauffeur: ',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                        ),
                      ),
                      const Text(
                        'Aissa Sow',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.directions_car, color: AppColors.primary, size: 20),
                      const SizedBox(width: 8),
                      const Text(
                        'Véhicule: ',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                        ),
                      ),
                      const Text(
                        'Berline - AB-123-CD',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.access_time, color: AppColors.primary, size: 20),
                      const SizedBox(width: 8),
                      const Text(
                        'Temps estimé: ',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                        ),
                      ),
                      const Text(
                        '2h 30min',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Peintre pour la ligne de trajet
class RoutePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.success.withOpacity(0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final path = Path();
    // Ligne courbe entre Dakar et Saint-Louis
    path.moveTo(100, 180);
    path.quadraticBezierTo(
      size.width / 2,
      100,
      size.width - 80,
      110,
    );

    canvas.drawPath(path, paint);

    // Flèches sur la ligne
    final arrowPaint = Paint()
      ..color = AppColors.success
      ..style = PaintingStyle.fill;

    // Dessiner quelques flèches pour indiquer la direction
    for (double t = 0.2; t < 1.0; t += 0.2) {
      final x = _bezierX(t, 100, size.width / 2, size.width - 80);
      final y = _bezierY(t, 180, 100, 110);
      _drawArrow(canvas, Offset(x, y), arrowPaint);
    }
  }

  double _bezierX(double t, double x0, double x1, double x2) {
    return (1 - t) * (1 - t) * x0 + 2 * (1 - t) * t * x1 + t * t * x2;
  }

  double _bezierY(double t, double y0, double y1, double y2) {
    return (1 - t) * (1 - t) * y0 + 2 * (1 - t) * t * y1 + t * t * y2;
  }

  void _drawArrow(Canvas canvas, Offset position, Paint paint) {
    final path = Path();
    path.moveTo(position.dx, position.dy);
    path.lineTo(position.dx - 5, position.dy - 8);
    path.lineTo(position.dx + 5, position.dy - 8);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Peintre pour la carte du Sénégal dans le suivi avec les couleurs du drapeau
class TrackingMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Couleurs du drapeau sénégalais
    const green = Color(0xFF00853F);
    const yellow = Color(0xFFFCD116);
    const red = Color(0xFFCE1126);
    
    final centerX = size.width / 2;
    final centerY = size.height / 2;
    final width = size.width * 0.65;
    final height = size.height * 0.75;
    
    final rect = Rect.fromCenter(
      center: Offset(centerX, centerY),
      width: width,
      height: height,
    );
    
    final path = Path();
    path.addRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(25)),
    );
    
    path.addRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          centerX + width / 2 - 25,
          centerY - height / 3,
          50,
          height / 1.5,
        ),
        const Radius.circular(20),
      ),
    );
    
    canvas.save();
    canvas.clipPath(path);
    
    final bandWidth = width / 3;
    
    // Bande verte
    final greenPaint = Paint()..color = green;
    canvas.drawRect(
      Rect.fromLTWH(
        centerX - width / 2,
        centerY - height / 2,
        bandWidth,
        height,
      ),
      greenPaint,
    );
    
    // Bande jaune
    final yellowPaint = Paint()..color = yellow;
    canvas.drawRect(
      Rect.fromLTWH(
        centerX - width / 2 + bandWidth,
        centerY - height / 2,
        bandWidth,
        height,
      ),
      yellowPaint,
    );
    
    // Bande rouge
    final redPaint = Paint()..color = red;
    canvas.drawRect(
      Rect.fromLTWH(
        centerX - width / 2 + bandWidth * 2,
        centerY - height / 2,
        bandWidth,
        height,
      ),
      redPaint,
    );
    
    canvas.restore();
    
    // Étoile verte au centre
    canvas.save();
    canvas.translate(centerX, centerY);
    _drawStar(canvas, green, 15);
    canvas.restore();
    
    // Contour
    final strokePaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawPath(path, strokePaint);
  }
  
  void _drawStar(Canvas canvas, Color color, double radius) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    
    final path = Path();
    const double pi = 3.141592653589793;
    const double angleStep = 2 * pi / 5;
    const double startAngle = -pi / 2;
    
    for (int i = 0; i < 10; i++) {
      final angle = startAngle + (i * angleStep / 2);
      final r = (i % 2 == 0) ? radius : radius * 0.4;
      final x = r * math.cos(angle);
      final y = r * math.sin(angle);
      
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

