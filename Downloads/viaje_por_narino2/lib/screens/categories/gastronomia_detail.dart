import 'package:flutter/material.dart';
import '../laguna_Cocha_detail_screen.dart';
import '../tumaco_detail_screen.dart';

class GastronomiaDetailScreen extends StatelessWidget {
  const GastronomiaDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),

      appBar: AppBar(
        title: const Text(
          "Gastronomía",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green,
        elevation: 0,
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Imagen de portada con degradado, igual a Travesías
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.asset(
                  "assets/categoria/gastronomia1.jpg",
                  height: 230,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              // Degradado oscuro abajo, igual al estilo anterior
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
                  "Sabores únicos\nde Nariño",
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

          // Subtítulo igual al de Travesías
          const Text(
            "Experiencias destacadas",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 20),

          /// Laguna de La Cocha
          _DestinationOption(
            title: "Laguna de La Cocha",
            description:
                "Trucha arcoíris, cuy asado, empanadas típicas y gastronomía tradicional nariñense.",
            image: "assets/images/laguna.jpg",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CochaDetailScreen()),
              );
            },
          ),

          const SizedBox(height: 18),

          /// Tumaco y El Morro
          _DestinationOption(
            title: "Tumaco y El Morro",
            description:
                "Encocados, ceviche de concha, arroz atoyao y lo mejor del Pacífico colombiano.",
            image: "assets/images/tumaco.jpg",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TumacoDetailScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}

// =====================================================================
// Tarjeta Mejorada (COPIADA DE TRAVESÍAS)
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
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 7,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // Imagen lateral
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

            // Texto 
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
