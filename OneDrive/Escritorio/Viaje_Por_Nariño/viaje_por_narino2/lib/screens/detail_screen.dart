// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../widgets/image_carousel.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../screens/auth_screen.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  final List<String> imgs = const [
    'assets/images/cumbal.jpg',
    'assets/images/cumbal1.jpg',
    'assets/images/cumbal2.jpg',
    'assets/images/cumbal3.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    //final auth = Provider.of<AuthService>(context);
    return Scaffold(
      backgroundColor: const Color(0xFFE6F4EA), // Fondo verde claro
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            automaticallyImplyLeading: false,
            expandedHeight: 250,
            pinned: false,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  const ImageCarousel(
                    images: [
                      'assets/images/cumbal.jpg',
                      'assets/images/cumbal1.jpg',
                      'assets/images/cumbal2.jpg',
                      'assets/images/cumbal3.jpg',
                    ],
                  ),
                  Positioned(
                    left: 8,
                    top: 5,
                    child: CircleAvatar(
                      backgroundColor: Colors.white70,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.green),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16.0),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const Text(
                  'Volcán Cumbal',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 0, 0, 0),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'El Volcán Cumbal, con sus 4,764 metros, no solo es el punto más alto de Nariño, sino también un lugar sagrado para las comunidades indígenas de la región. Su ascenso es una peregrinación a través de ecosistemas de páramo únicos, culminando en un paisaje lunar con fumarolas activas y vistas que dominan la cordillera de los Andes.',
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 16),

                // 🔻 Aquí continúa todo lo que tenías dentro de SingleChildScrollView:
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    _InfoCard(title: 'Altitud', value: '4,764 msnm'),
                    _InfoCard(
                        title: 'Clima', value: 'Frío de páramo (2°C - 10°C)'),
                    _InfoCard(title: 'Dificultad', value: 'Alta'),
                  ],
                ),

                const SizedBox(height: 16),
                // Expandable sections
                _Section(
                  title: 'Descripción e Historia',
                  content:
                      'El Nevado de Cumbal es un estratovolcán activo, considerado un lugar sagrado por el pueblo indígena de los Pastos. Históricamente, ha sido un referente geográfico y espiritual. Hoy, representa uno de los mayores desafíos de montañismo en Colombia.',
                ),
                _Section(
                  title: 'Clima y Mejor Época',
                  content:
                      'Patrones: Frío de páramo (2°C - 10°C). Vientos fuertes y alta probabilidad de neblina. Época ideal: Diciembre a marzo (temporada seca).',
                ),
                _Section(
                  title: 'Vestimenta y Equipo',
                  content:
                      'Vestimenta: Ropa térmica por capas, chaqueta impermeable, guantes, gorro, botas de montaña. Equipamiento: Bastones de trekking, gafas con filtro UV, protector solar, linterna frontal, agua y snacks energéticos.',
                ),
                _Section(
                  title: 'Riesgos y Seguridad',
                  content:
                      'Riesgos: Mal de altura (soroche), hipotermia, cambios climáticos súbitos. No desviarse de los senderos.. Seguridad: Asciende siempre con un guía certificado. Informa tu ruta y no subestimes la montaña.',
                ),
                _Section(
                  title: 'Respeto Cultural',
                  content:
                      'Es un sitio sagrado. Respeta las creencias locales y pide permiso antes de fotografiar a personas.',
                ),
                _Section(
                  title: 'Transporte',
                  content:
                      'Bus Pasto-Cumbal: 20,000 COP. Jeep Cumbal-base del volcán: 80,000 - 100,000 COP (ida y vuelta).',
                ),
                _Section(
                  title: 'Alojamiento',
                  content:
                      'Hoteles sencillos en Cumbal: 50,000 - 80,000 COP por noche.',
                ),
                _Section(
                  title: 'Gastronomia',
                  content:
                      'Restaurantes locales en Cumbal con menús del día (trucha, cuy): 15,000 - 25,000 COP.',
                ),
                _Section(
                  title: 'Concejos (Tips)',
                  content:
                      'Aclimatarse a la altitud al menos un día en Pasto o Ipiales antes de ascender. Contratar un guía local es obligatorio y garantiza seguridad.',
                ),

                // [...] (el resto de secciones se quedan igual)
                const SizedBox(height: 16),
                // Mapa
                const Text(
                  'Ubicación',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 0, 0, 0)),
                ),

                const SizedBox(height: 8),
                SizedBox(
                  height: 180,
                  child: FlutterMap(
                    options: MapOptions(
                        center: LatLng(0.9556635, -77.884666), zoom: 14),
                    children: [
                      TileLayer(
                        urlTemplate:
                            'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      ),
                      MarkerLayer(markers: [
                        Marker(
                          width: 50,
                          height: 50,
                          point: LatLng(0.9556635, -77.884666),
                          child: const Icon(
                            Icons.location_on,
                            color: Colors.green,
                            size: 40,
                          ),
                        )
                      ])
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Comentarios
                _ReviewsSection(reviewKey: 'cumbal_reviews'),

                const SizedBox(height: 32),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String value;
  const _InfoCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    // Mapeo para asignar íconos según el título
    final Map<String, String> iconsMap = {
      'Altitud': 'assets/icons/altitud.png',
      'Clima': 'assets/icons/clima.png',
      'Dificultad': 'assets/icons/dificultad.png',
    };

    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
                color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center, // 👈 Centrado
          children: [
            if (iconsMap[title] != null)
              Image.asset(
                iconsMap[title]!,
                height: 40,
              ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                  fontSize: 14,
                  color: Colors.green,
                  fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatefulWidget {
  final String title;
  final String content;
  const _Section({required this.title, required this.content});

  @override
  State<_Section> createState() => _SectionState();
}

class _SectionState extends State<_Section> {
  bool open = false;

  @override
  Widget build(BuildContext context) {
    final Map<String, String> iconsMap = {
      'Descripción e Historia': 'assets/icons/descripcion.png',
      'Clima y Mejor Época': 'assets/icons/pronostico.png',
      'Vestimenta y Equipo': 'assets/icons/vestimenta.png',
      'Riesgos y Seguridad': 'assets/icons/riesgo.png',
      'Respeto Cultural': 'assets/icons/respeto.png',
      'Transporte': 'assets/icons/transporte.png',
      'Alojamiento': 'assets/icons/alojamiento.png',
      'Gastronomia': 'assets/icons/gastronomia.png',
      'Concejos (Tips)': 'assets/icons/tips.png',
    };

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: ExpansionTile(
        iconColor: Colors.green,
        collapsedIconColor: Colors.green,
        leading: iconsMap[widget.title] != null
            ? Image.asset(
                iconsMap[widget.title]!,
                height: 30,
                width: 30,
              )
            : null, // 👈 Ícono al lado izquierdo
        title: Text(
          widget.title,
          style: const TextStyle(
              fontWeight: FontWeight.bold, color: Color.fromARGB(255, 0, 0, 0)),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(widget.content),
          )
        ],
      ),
    );
  }
}

class _ReviewsSection extends StatefulWidget {
  final String reviewKey;
  const _ReviewsSection({required this.reviewKey});

  @override
  State<_ReviewsSection> createState() => _ReviewsSectionState();
}

class _ReviewsSectionState extends State<_ReviewsSection> {
  final TextEditingController _controller = TextEditingController();
  int _rating = 0;
  List<Map<String, dynamic>> _reviews = [];

  @override
  void initState() {
    super.initState();
    _loadReviews();
  }

  Future<void> _loadReviews() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(widget.reviewKey);

    if (saved != null) {
      setState(() {
        _reviews = List<Map<String, dynamic>>.from(jsonDecode(saved));
      });
    } else {
      // Si no hay comentarios guardados, agrega uno por defecto
      _reviews = [
        {
          'user': 'Turista anónimo',
          'comment':
              '¡Este lugar se ve increíble! 😍 No puedo esperar para visitarlo.',
          'rating': 5,
          'date': DateTime.now().toString(),
        }
      ];
      await prefs.setString(widget.reviewKey, jsonEncode(_reviews));
    }
  }

  Future<void> _saveReviews() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        widget.reviewKey, jsonEncode(_reviews)); // ✅ corregido
  }

  void _addReview(String user, String comment, int rating) {
    final newReview = {
      'user': user,
      'comment': comment,
      'rating': rating,
      'date': DateTime.now().toString(),
    };

    setState(() {
      _reviews.insert(0, newReview);
    });
    _saveReviews();
    _controller.clear();
    setState(() => _rating = 0);
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthService>(context);
    final loggedUser = auth.currentUser?.name ?? "Invitado";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Opiniones de Viajeros',
          style: TextStyle(
              fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
        ),
        const SizedBox(height: 12),

        // ✅ Mostrar lista de reseñas existentes
        ..._reviews.map((r) {
          final date = DateTime.tryParse(r['date'] ?? '') ??
              DateTime.now().subtract(const Duration(days: 1));
          final diffDays = DateTime.now().difference(date).inDays;

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 6),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.green.shade100,
                    child: Text(
                      r['user'][0].toUpperCase(),
                      style: const TextStyle(color: Colors.green),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(r['user'],
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            Text(
                              diffDays == 0
                                  ? 'hoy'
                                  : 'hace $diffDays día${diffDays > 1 ? 's' : ''}',
                              style: const TextStyle(
                                  color: Colors.grey, fontSize: 12),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: List.generate(
                            5,
                            (index) => Icon(
                              index < (r['rating'] ?? 0)
                                  ? Icons.star
                                  : Icons.star_border,
                              color: Colors.amber,
                              size: 18,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(r['comment']),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }),

        const SizedBox(height: 12),

        // 🌟 Versión mejorada visualmente
        if (!auth.loggedIn) ...[
          const SizedBox(height: 16),
          Center(
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              color: Colors.green.shade50,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.rate_review,
                        color: Colors.green.shade400, size: 48),
                    const SizedBox(height: 12),
                    const Text(
                      "¿Quieres compartir tu experiencia?",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "Inicia sesión para dejar tu comentario y calificación.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const AuthScreen()),
                        );
                        if (result == true && mounted) {
                          setState(() {});
                        }
                      },
                      icon: const Icon(Icons.login, color: Colors.white),
                      label: const Text(
                        "Iniciar sesión",
                        style: TextStyle(color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade400,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 3,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ] else ...[
          // ✅ Área de nuevo comentario (solo si está logueado)
          Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Text(
                    'Deja un comentario',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      return IconButton(
                        icon: Icon(
                          index < _rating ? Icons.star : Icons.star_border,
                          color: Colors.amber,
                          size: 30,
                        ),
                        onPressed: () {
                          setState(() {
                            _rating = index + 1;
                          });
                        },
                      );
                    }),
                  ),
                  TextField(
                    controller: _controller,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      hintText: '¡Cuéntanos tu experiencia!',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () {
                      if (_controller.text.trim().isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content:
                                Text('El comentario no puede estar vacío.'),
                            backgroundColor: Colors.redAccent,
                          ),
                        );
                        return;
                      }
                      if (_rating == 0) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Debes asignar una calificación.'),
                            backgroundColor: Colors.orangeAccent,
                          ),
                        );
                        return;
                      }

                      _addReview(loggedUser, _controller.text.trim(), _rating);

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Comentario enviado correctamente.'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade400,
                    ),
                    icon: const Icon(Icons.send, color: Colors.white),
                    label: const Text(
                      'Enviar Comentario',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
