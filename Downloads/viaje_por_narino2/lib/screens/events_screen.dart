import 'package:flutter/material.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final events = [
      {
        "title": "Carnaval de Negros y Blancos",
        "image": "assets/eventos/negros_blancos.jpg",
        "date": "2 al 7 de enero",
        "location": "San Juan de Pasto",
        "description":
            "Es la fiesta más grande del sur de Colombia y Patrimonio Cultural Inmaterial de la Humanidad. Celebra la diversidad, la unidad y la alegría con desfiles, carrozas monumentales, comparsas, música y pintura corporal."
      },
      {
        "title": "Carnaval del Fuego",
        "image": "assets/eventos/carnaval_fuego.jpg",
        "date": "Segunda semana de febrero",
        "location": "San Andrés de Tumaco",
        "description":
            "Fiesta afrodescendiente que exalta la cultura del Pacífico sur con danzas tradicionales, tambores, marimbas y comparsas marítimas. Representa la fuerza, resistencia y alegría del pueblo tumaqueño."
      },
      {
        "title": "Semana Santa en Ipiales",
        "image": "assets/eventos/semana_santa.jpg",
        "date": "Marzo - Abril",
        "location": "Ipiales",
        "description":
            "Celebración religiosa reconocida por sus procesiones solemnes, arte sacro y participación comunitaria. Una tradición cultural y espiritual profundamente arraigada en la región."
      },
    ];

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          backgroundColor: Colors.green.shade700,
          expandedHeight: 100,
          floating: true,
          pinned: false,
          flexibleSpace: FlexibleSpaceBar(
            titlePadding: const EdgeInsets.only(left: 16, bottom: 16),
            centerTitle: false,
            title: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Eventos y Festividades",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 4),

                Text(
                  "Vive la cultura y la alegría de Nariño.",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            background: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),
        ),

        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final e = events[index];
                return _EventCard(
                  title: e["title"]!,
                  image: e["image"]!,
                  date: e["date"]!,
                  location: e["location"]!,
                  description: e["description"]!,
                );
              },
              childCount: events.length,
            ),
          ),
        ),
      ],
    );
  }
}

class _EventCard extends StatelessWidget {
  final String title, image, date, location, description;

  const _EventCard({
    required this.title,
    required this.image,
    required this.date,
    required this.location,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.08),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            child: Image.asset(
              image,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Título del evento
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 10),

                /// Fecha y lugar
                Row(
                  children: [
                    const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                    const SizedBox(width: 6),
                    Text(date),
                    const SizedBox(width: 22),
                    const Icon(Icons.location_on, size: 16, color: Colors.grey),
                    const SizedBox(width: 6),
                    Text(location),
                  ],
                ),

                const SizedBox(height: 14),

                /// Descripción
                Text(
                  description,
                  textAlign: TextAlign.justify,
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    height: 1.25,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
