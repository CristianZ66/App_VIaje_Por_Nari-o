import 'package:flutter/material.dart';
import '../laguna_Verde_detail_screen.dart';
import '../lajas_detail_screen.dart';

class TravesiaDetailScreen extends StatelessWidget {
  const TravesiaDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),

      appBar: AppBar(
        title: const Text(
          "Travesías",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green,
        elevation: 0,
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // imagen de portada con efecto moderno
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.asset(
                  "assets/categoria/travesia1.jpg",
                  height: 230,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              // Degradado suave
              Container(
                height: 230,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withOpacity(0.45),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),

              Positioned(
                left: 16,
                bottom: 16,
                child: Text(
                  "Explora Nariño\na tu ritmo",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    height: 1.3,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Subtítulo elegante
          const Text(
            "Aventuras destacadas",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 20),

          /// Laguna Verde
          _DestinationOption(
            title: "Laguna Verde",
            description:
                "Maravilla natural ubicada en el volcán Azufral. Perfecta para senderismo y fotografía.",
            image: "assets/images/lagunaVerde.jpg",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const LagunaVerdeDetailScreen()),
              );
            },
          ),

          const SizedBox(height: 18),

          /// Santuario de Las Lajas
          _DestinationOption(
            title: "Santuario de Las Lajas",
            description:
                "Considerado uno de los templos más hermosos del mundo, construido sobre un abismo.",
            image: "assets/images/santuario.jpg",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LajasDetailScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}

// =====================================================================
//  Tarjeta Mejorada
// =====================================================================

class _DestinationOption extends StatelessWidget {
  final String title;
  final String description;
  final String image;
  final VoidCallback onTap;

  const _DestinationOption({
    required this.title,
    required this.description,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 7,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // Image
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(14),
                bottomLeft: Radius.circular(14),
              ),
              child: Image.asset(
                image,
                width: 120,
                height: 95,
                fit: BoxFit.cover,
              ),
            ),

            //  Textos
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      description,
                      style: const TextStyle(
                        height: 1.3,
                        fontSize: 13,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
