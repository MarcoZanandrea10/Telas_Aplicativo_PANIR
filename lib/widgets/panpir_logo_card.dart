import 'package:flutter/material.dart';

import '../core/app_theme.dart';

class PanpirLogoCard extends StatelessWidget {
  const PanpirLogoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white,
              Color(0xFFFFF3E0),
              Color(0xFFE8F5E9),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              top: -35,
              right: -25,
              child: _CircleDecoration(
                color: AppTheme.orange.withValues(alpha: 0.9),
                size: 100,
              ),
            ),
            Positioned(
              bottom: -45,
              left: -35,
              child: _CircleDecoration(
                color: AppTheme.blue.withValues(alpha: 0.9),
                size: 115,
              ),
            ),
            Positioned(
              bottom: 20,
              right: 20,
              child: Icon(
                Icons.eco,
                color: AppTheme.green.withValues(alpha: 0.16),
                size: 80,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.restaurant_menu,
                        color: AppTheme.green,
                        size: 34,
                      ),
                      SizedBox(width: 10),
                      Icon(
                        Icons.favorite,
                        color: AppTheme.orange,
                        size: 30,
                      ),
                      SizedBox(width: 10),
                      Icon(
                        Icons.health_and_safety,
                        color: AppTheme.blue,
                        size: 34,
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: 'PAN',
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 2,
                            color: AppTheme.blue,
                          ),
                        ),
                        TextSpan(
                          text: 'PIR',
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 2,
                            color: AppTheme.green,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.orange,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'SAÚDE • NUTRIÇÃO • COMUNIDADE',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                        letterSpacing: 0.8,
                      ),
                    ),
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

class _CircleDecoration extends StatelessWidget {
  final Color color;
  final double size;

  const _CircleDecoration({
    required this.color,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}