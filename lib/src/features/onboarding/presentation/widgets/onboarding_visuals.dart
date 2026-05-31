import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// 1. Journey Planner Premium Visual
class JourneyPlannerVisual extends StatelessWidget {
  const JourneyPlannerVisual({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: SizedBox(
        width: 320,
        height: 240,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Background glow
            Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: colorScheme.primary.withValues(alpha: 0.15),
                    blurRadius: 40,
                    spreadRadius: 10,
                  ),
                ],
              ),
            ),

            // Main Ticket Card
            Positioned(
              top: 20,
              child: Card(
                elevation: 8,
                shadowColor: colorScheme.primary.withValues(alpha: 0.2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Container(
                  width: 260,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      colors: [
                        colorScheme.surfaceContainerHigh,
                        colorScheme.surfaceContainer,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _AirportCode(code: 'JFK', city: 'New York', colorScheme: colorScheme, textTheme: textTheme),
                          Icon(Icons.flight_takeoff_rounded, color: colorScheme.primary),
                          _AirportCode(code: 'CDG', city: 'Paris', colorScheme: colorScheme, textTheme: textTheme),
                        ],
                      ),
                      const Divider(height: 30, thickness: 1, color: Colors.black12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _TicketInfo(label: 'Date', value: '18 Jun', textTheme: textTheme),
                          _TicketInfo(label: 'Gate', value: 'B24', textTheme: textTheme),
                          _TicketInfo(label: 'Seat', value: '12A', textTheme: textTheme),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ).animate().fade(duration: 600.ms).slideY(begin: 0.1, duration: 600.ms),

            // Floating Glassmorphic Hotel Badge
            Positioned(
              bottom: 10,
              right: 10,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  width: 140,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.8),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: colorScheme.outlineVariant.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: colorScheme.tertiary.withValues(alpha: 0.2),
                        child: Icon(Icons.hotel_rounded, size: 16, color: colorScheme.tertiary),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Hotel',
                              style: textTheme.labelSmall?.copyWith(color: colorScheme.onSurfaceVariant),
                            ),
                            Text(
                              'Booked',
                              style: textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colorScheme.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
                .animate()
                .fade(delay: 300.ms, duration: 500.ms)
                .slideY(begin: 0.3, duration: 500.ms)
                .then()
                .animate(onPlay: (controller) => controller.repeat(reverse: true))
                .slideY(begin: 0, end: -0.08, duration: 2.seconds, curve: Curves.easeInOut),
          ],
        ),
      ),
    );
  }
}

/// 2. Friends Discovery Premium Visual
class FriendsDiscoveryVisual extends StatelessWidget {
  const FriendsDiscoveryVisual({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: SizedBox(
        width: 320,
        height: 240,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Glowing Radar Rings
            CustomPaint(
              size: const Size(220, 220),
              painter: _RadarPainter(color: colorScheme.primary),
            ).animate(onPlay: (controller) => controller.repeat())
             .scale(begin: const Offset(0.85, 0.85), end: const Offset(1.05, 1.05), duration: 3.seconds, curve: Curves.easeInOut),

            // Center User Node
            CircleAvatar(
              radius: 28,
              backgroundColor: colorScheme.primaryContainer,
              child: CircleAvatar(
                radius: 24,
                backgroundColor: colorScheme.primary,
                child: const Icon(Icons.person_pin_circle_rounded, size: 28, color: Colors.white),
              ),
            ).animate().scale(duration: 500.ms, curve: Curves.elasticOut),

            // Floating Friend Node 1 (Teal)
            Positioned(
              top: 30,
              left: 40,
              child: _FriendBubble(
                icon: Icons.person_rounded,
                bgColor: Colors.teal.shade100,
                iconColor: Colors.teal,
                label: 'Alex',
              ),
            )
                .animate()
                .fade(delay: 200.ms)
                .scale(delay: 200.ms)
                .then()
                .animate(onPlay: (controller) => controller.repeat(reverse: true))
                .slideY(begin: 0, end: 0.1, duration: 1.8.seconds, curve: Curves.easeInOut),

            // Floating Friend Node 2 (Orange)
            Positioned(
              bottom: 40,
              left: 30,
              child: _FriendBubble(
                icon: Icons.person_3_rounded,
                bgColor: Colors.orange.shade100,
                iconColor: Colors.orange,
                label: 'Sofia',
              ),
            )
                .animate()
                .fade(delay: 400.ms)
                .scale(delay: 400.ms)
                .then()
                .animate(onPlay: (controller) => controller.repeat(reverse: true))
                .slideY(begin: 0, end: -0.08, duration: 2.2.seconds, curve: Curves.easeInOut),

            // Floating Friend Node 3 (Indigo)
            Positioned(
              top: 60,
              right: 35,
              child: _FriendBubble(
                icon: Icons.person_2_rounded,
                bgColor: Colors.indigo.shade100,
                iconColor: Colors.indigo,
                label: 'Liam',
              ),
            )
                .animate()
                .fade(delay: 600.ms)
                .scale(delay: 600.ms)
                .then()
                .animate(onPlay: (controller) => controller.repeat(reverse: true))
                .slideY(begin: 0, end: 0.08, duration: 2.seconds, curve: Curves.easeInOut),
          ],
        ),
      ),
    );
  }
}

/// 3. Trending Destinations Premium Visual
class TrendingDestinationsVisual extends StatelessWidget {
  const TrendingDestinationsVisual({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: SizedBox(
        width: 320,
        height: 240,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Left Background Card
            Transform.translate(
              offset: const Offset(-50, -10),
              child: Transform.rotate(
                angle: -0.1,
                child: _DestinationCard(
                  title: 'Tokyo',
                  rating: '4.8',
                  gradient: const [Color(0xFF8A2387), Color(0xFFE94057)],
                  textTheme: textTheme,
                ),
              ),
            ).animate().fade(duration: 500.ms).slideX(begin: 0.2),

            // Right Background Card
            Transform.translate(
              offset: const Offset(50, 10),
              child: Transform.rotate(
                angle: 0.1,
                child: _DestinationCard(
                  title: 'Rome',
                  rating: '4.7',
                  gradient: const [Color(0xFF11998e), Color(0xFF38ef7d)],
                  textTheme: textTheme,
                ),
              ),
            ).animate().fade(delay: 200.ms, duration: 500.ms).slideX(begin: -0.2),

            // Center Primary Card
            _DestinationCard(
              title: 'Paris',
              rating: '4.9',
              gradient: [colorScheme.primary, colorScheme.tertiary],
              textTheme: textTheme,
              isPrimary: true,
            )
                .animate()
                .fade(delay: 400.ms, duration: 600.ms)
                .scale(delay: 400.ms, duration: 600.ms, curve: Curves.easeOutBack)
                .then()
                .animate(onPlay: (controller) => controller.repeat(reverse: true))
                .slideY(begin: 0, end: -0.05, duration: 2.seconds, curve: Curves.easeInOut),
          ],
        ),
      ),
    );
  }
}

// Helpers Widgets

class _AirportCode extends StatelessWidget {
  const _AirportCode({
    required this.code,
    required this.city,
    required this.colorScheme,
    required this.textTheme,
  });

  final String code;
  final String city;
  final ColorScheme colorScheme;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          code,
          style: textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w900,
            color: colorScheme.primary,
            letterSpacing: 0.5,
          ),
        ),
        Text(
          city,
          style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}

class _TicketInfo extends StatelessWidget {
  const _TicketInfo({
    required this.label,
    required this.value,
    required this.textTheme,
  });

  final String label;
  final String value;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textTheme.labelSmall?.copyWith(color: Colors.black38),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}

class _FriendBubble extends StatelessWidget {
  const _FriendBubble({
    required this.icon,
    required this.bgColor,
    required this.iconColor,
    required this.label,
  });

  final IconData icon;
  final Color bgColor;
  final Color iconColor;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(3),
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: CircleAvatar(
            radius: 20,
            backgroundColor: bgColor,
            child: Icon(icon, color: iconColor, size: 20),
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.black87,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}

class _DestinationCard extends StatelessWidget {
  const _DestinationCard({
    required this.title,
    required this.rating,
    required this.gradient,
    required this.textTheme,
    this.isPrimary = false,
  });

  final String title;
  final String rating;
  final List<Color> gradient;
  final TextTheme textTheme;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isPrimary ? 130 : 110,
      height: isPrimary ? 170 : 140,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: gradient,
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        boxShadow: [
          BoxShadow(
            color: gradient[0].withValues(alpha: 0.3),
            blurRadius: 15,
            spreadRadius: isPrimary ? 2 : 0,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star_rounded, color: Colors.amber, size: 14),
                const SizedBox(width: 2),
                Text(
                  rating,
                  style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const Spacer(),
          Text(
            title,
            style: (isPrimary ? textTheme.titleMedium : textTheme.titleSmall)?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'Trending',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}

class _RadarPainter extends CustomPainter {
  _RadarPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final center = Offset(size.width / 2, size.height / 2);
    canvas.drawCircle(center, size.width * 0.45, paint);
    canvas.drawCircle(center, size.width * 0.30, paint);
    canvas.drawCircle(center, size.width * 0.15, paint);

    // Draw swept line
    final sweptPaint = Paint()
      ..color = color.withValues(alpha: 0.05)
      ..style = PaintingStyle.fill;
    
    final path = Path()
      ..moveTo(center.dx, center.dy)
      ..relativeLineTo(0, -size.height * 0.45)
      ..arcToPoint(
        Offset(center.dx + size.width * 0.32, center.dy - size.height * 0.32),
        radius: Radius.circular(size.width * 0.45),
      )
      ..close();
    canvas.drawPath(path, sweptPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
