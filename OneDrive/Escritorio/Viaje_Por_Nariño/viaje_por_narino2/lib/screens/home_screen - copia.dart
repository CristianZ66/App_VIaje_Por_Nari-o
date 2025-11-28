import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/destination_card.dart';
import 'detail_screen.dart';
import 'lajas_detail_screen.dart';
import 'laguna_Cocha_detail_screen.dart';
import 'laguna_Verde_detail_screen.dart';
import 'volcan_detail_screen.dart';
import 'tumaco_detail_screen.dart';
import 'profile_screen.dart';
import 'auth_screen.dart';
import '../services/auth_service.dart';
import '../screens/categories/travesia_detail.dart';
import '../screens/categories/sitios_detail.dart';
import '../screens/categories/gastronomia_detail.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // reconstrucción ligera de cambio providers al iniciar.
    Future.microtask(() {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthService>(); // cambios
    const greenLight = Color(0xFFE8F5E9);
    const greenDark = Color(0xFF1B5E20);

    final List<Widget> screens = [
      _buildMainContent(context),
      const _CategoriesPlaceholder(), //MUESTRAR  CATEGORÍAS
      _buildSimpleMessage("Eventos y festividades próximamente..."),
      auth.loggedIn ? const ProfileScreen() : const _GuestPlaceholder(),
    ];

    return Scaffold(
      // AnimatedSwitcher 
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 320),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        child: SizedBox.expand(
          key: ValueKey<int>(_currentIndex),
          child: screens[_currentIndex],
        ),
      ),

      // Barra inferior 
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, -2))
        ]),
        child: BottomNavigationBar(
          backgroundColor: greenLight,
          selectedItemColor: greenDark,
          unselectedItemColor: const Color.fromARGB(255, 78, 76, 76),
          currentIndex: _currentIndex,
          onTap: (i) async {
            final auth = Provider.of<AuthService>(context, listen: false);

            // Si el usuario intenta ir al Perfil sin sesión activa
            if (i == 3 && !auth.loggedIn) {
              // En lugar de quedarse en blanco, mostramos el placeholder
              setState(() => _currentIndex = 3);
              return;
            }

            // Cambiar pestaña normalmente
            setState(() => _currentIndex = i);
          },
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
            BottomNavigationBarItem(
                icon: Icon(Icons.grid_view), label: 'Categorías'),
            BottomNavigationBarItem(icon: Icon(Icons.event), label: 'Eventos'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
          ],
        ),
      ),
    );
  }

  /// Mensaje simple para secciones vacías
  Widget _buildSimpleMessage(String text) {
    return Center(
      child: Text(
        text,
        style: const TextStyle(color: Colors.green, fontSize: 16),
      ),
    );
  }

  /// Pantalla principal de inicio
  Widget _buildMainContent(BuildContext context) {
    final destinos = [
      {'title': 'Volcán Cumbal', 'image': 'assets/images/cumbal.jpg'},
      {
        'title': 'Santuario de Las Lajas',
        'image': 'assets/images/santuario.jpg'
      },
      {'title': 'Laguna de La Cocha', 'image': 'assets/images/laguna.jpg'},
      {'title': 'Volcán Galeras', 'image': 'assets/images/volcan.jpg'},
      {
        'title': 'Laguna Verde, Volcán Azufral',
        'image': 'assets/images/lagunaVerde.jpg'
      },
      {'title': 'Tumaco y El Morro', 'image': 'assets/images/tumaco.jpg'},
    ];

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          backgroundColor: Colors.green.shade700,
          expandedHeight: 100,
          floating: true,
          pinned: false,
          flexibleSpace: FlexibleSpaceBar(
            titlePadding: const EdgeInsets.only(bottom: 12),
            centerTitle: true,
            title: const Text(
              'Travesías por Nariño',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [
                  Shadow(
                      color: Colors.black45,
                      offset: Offset(1, 1),
                      blurRadius: 2)
                ],
              ),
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
          padding: const EdgeInsets.all(16.0),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              const Text(
                'Descubre la magia, cultura y paisajes que Nariño tiene para ofrecer.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.green,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 16),
              // ignore: prefer_const_constructors
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('Destinos Principales',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  // acción rápida: ver todos (placeholder)
                  Text('Ver todos', style: TextStyle(color: Colors.green)),
                ],
              ),
              const SizedBox(height: 12),
            ]),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.78,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final destino = destinos[index];
                return Hero(
                  tag: destino['title']!,
                  child: DestinationCard(
                    title: destino['title']!,
                    image: destino['image']!,
                    onTap: () => _navigateToDetail(context, destino['title']!),
                  ),
                );
              },
              childCount: destinos.length,
            ),
          ),
        ),
      ],
    );
  }

  void _navigateToDetail(BuildContext context, String title) {
    Widget page;
    switch (title) {
      case 'Volcán Cumbal':
        page = const DetailScreen();
        break;
      case 'Santuario de Las Lajas':
        page = const LajasDetailScreen();
        break;
      case 'Laguna de La Cocha':
        page = const CochaDetailScreen();
        break;
      case 'Volcán Galeras':
        page = const VolcanDetailScreen();
        break;
      case 'Laguna Verde, Volcán Azufral':
        page = const LagunaVerdeDetailScreen();
        break;
      case 'Tumaco y El Morro':
        page = const TumacoDetailScreen();
        break;
      default:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Lugar no implementado')),
        );
        return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }
}

/// Placeholder cuando el usuario no ha iniciado sesión (para la pestaña Perfil)
class _GuestPlaceholder extends StatelessWidget {
  const _GuestPlaceholder();

  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    final auth = Provider.of<AuthService>(context, listen: true);

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.lock_outline, size: 80, color: Colors.green.shade500),
            const SizedBox(height: 16),
            const Text(
              'Inicia sesión para acceder a tu perfil',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 17, color: Colors.black87),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              icon: const Icon(Icons.login, color: Colors.white),
              label: const Text(
                'Ir a iniciar sesión',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade700,
                padding:
                    const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () async {
                final result = await Navigator.push<bool>(
                  context,
                  MaterialPageRoute(builder: (_) => const AuthScreen()),
                );

                // Si inició sesión con éxito, actualizar HomeScreen
                if (result == true && context.mounted) {
                  final state =
                      context.findAncestorStateOfType<_HomeScreenState>();
                  // ignore: invalid_use_of_protected_member
                  state?.setState(() => state._currentIndex = 3);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

//placeholder para categorias
// 🌿 CATEGORÍAS – DISEÑO MEJORADO
class _CategoriesPlaceholder extends StatelessWidget {
  const _CategoriesPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20), // ⭐ Nuevo padding lateral
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Categorías",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            "Explora Nariño a tu manera.",
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade700,
            ),
          ),

          const SizedBox(height: 24),

          /// --- Fila 1 ---
          Row(
            children: [
              Expanded(
                child: _CategoryCard(
                  title: "Travesías",
                  imagePath: "assets/categoria/travesias.png",
                  icon: Icons.landscape,
                  iconColor: Colors.green,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TravesiaDetailScreen(),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _CategoryCard(
                  title: "Gastronomía",
                  imagePath: "assets/categoria/gastronomia.png",
                  icon: Icons.restaurant,
                  iconColor: Colors.green,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const GastronomiaDetailScreen(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          /// --- Fila 2 ---
          Row(
            children: [
              Expanded(
                child: _CategoryCard(
                  title: "Sitios\nEmblemáticos",
                  imagePath: "assets/categoria/sitios.png",
                  icon: Icons.account_balance,
                  iconColor: Colors.green,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const SitiosDetailScreen(),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 16),

              /// ⭐ Nueva Categoría: Próximamente
              Expanded(
                child: _CategoryCard(
                  title: "Próximamente",
                  imagePath: "assets/categoria/proximamente.png",
                  icon: Icons.lock_clock,
                  iconColor: Colors.grey,
                  onTap: () {
                    // No navega, es solo informativo
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Esta categoría estará disponible pronto."),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String title;
  final String imagePath;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.title,
    required this.imagePath,
    required this.icon,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 150,

        constraints: const BoxConstraints(
          minHeight: 160,
          maxHeight: 190,
        ),

        padding: const EdgeInsets.symmetric(vertical: 14),
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.green.shade200, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.green.withOpacity(0.08),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              width: 68,
              height: 68,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey.shade300, width: 2),
                image: DecorationImage(
                  image: AssetImage(imagePath),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 10),

            Icon(icon, size: 26, color: iconColor),

            const SizedBox(height: 10),

            SizedBox(
              width: 110,
              child: Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 2,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


