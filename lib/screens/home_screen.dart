import 'dart:ui';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:radioactiva_tx/helpers/providers/app_provider.dart';
import 'package:radioactiva_tx/models/station_model.dart';
import 'package:radioactiva_tx/screens/onboarding_screen.dart';
import 'package:radioactiva_tx/services/audio_service.dart';
import 'package:radioactiva_tx/widgets/program_carousel.dart';
import '../helpers/constants.dart';
import 'package:radioactiva_tx/widgets/station_card.dart';
import 'package:radioactiva_tx/widgets/mini_player.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  late PageController _pageController = PageController(viewportFraction: 0.85);
  int _selectedIndex = 0;

  //Lista estática de los anuncios
  final List<String> dummyAnuncios = [
    'https://www.radioactivatx.org/wp-content/uploads/elementor/thumbs/WhatsApp-Image-2025-05-07-at-17.44.39-1-r5hfduv9ahmml702yky6m6vj7ikcohfu7selwjmx0g.webp',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRLCNRHBiIC-zOxwGQWtttuzciJEw_KIrGbbQ&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTm2JlzprON2s71J7v4m8xR2t22JdPGgRcvyQ&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ3yL3nTIZPCS4h0NU9cpHGK0GP0-2lib6gLA&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRqLuB55ccoFYOsT62o8WvlYZVNIOL3iYYrXA&s',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _pageController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    if (state == AppLifecycleState.paused || state == AppLifecycleState.detached) {
      MyAudioService().pause(); 
    }
  }

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);
    return Stack(
      children: [
        Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          drawer: Drawer(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
              // Encabezado del Menú
              Container(
                width: double.infinity,
                height: 280,
                child: DrawerHeader(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [appYellow, const Color.fromARGB(255, 255, 213, 5), const Color.fromARGB(255, 0, 0, 0)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'RTx',
                        style: TextStyle(color: const Color.fromARGB(179, 0, 0, 0), fontSize: 45, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
      
              // Opciones del Menú
              ListTile(
                leading: Icon(
                  appProvider.isDarkMode ? Icons.dark_mode : Icons.wb_sunny_outlined,
                ),
                title: const Text('Modo Oscuro'),
                trailing: Switch(
                  value: appProvider.isDarkMode,
                  onChanged: (value) {
                    appProvider.toggleTheme();
                  },
                ),
                onTap: () {
                  
                },
              ),
      
              ListTile(
                leading: const Icon(Icons.share),
                title: const Text('Comparte con un amigo'),
                onTap: () {
                  // Aquí usarías tu SocialService
                },
              ),
      
              ListTile(
                leading: const Icon(Icons.star_rate),
                title: const Text('¡Califica nuestra app!'),
                onTap: () {
                  
                },
              ),
      
              ListTile(
                leading: const Icon(Icons.groups),
                title: const Text('Nuestra misión'),
                onTap: () {
                  
                },
              ),
      
              ListTile(
                //Icono de documento con lápiz
                leading: const Icon(Icons.description),
                title: const Text('Política de Privacidad'),
                onTap: () {
                  
                },
              ),
      
              ListTile(
                leading: const Icon(Icons.radio),
                title: const Text('Escúchanos en'),
                onTap: () {
                  
                },
              ),
      
              ListTile(
                leading: const Icon(Icons.shopping_cart),
                title: const Text('Productos'),
                onTap: () {
                  
                },
              ),
      
              ListTile(
                leading: const Icon(Icons.info_rounded),
                title: const Text('Version 1.2.0'),
                onTap: () {
                  
                },
              ),
            ],
          ),
        ),
        body: Container(
          color: Theme.of(context).scaffoldBackgroundColor,
          child: SafeArea(
            child: Stack(
              children: [
              Positioned.fill(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(top: 130, bottom: 120),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionTitle('Nuestras ', 'Estaciones'),
                      const SizedBox(height: 15),
      
                      SizedBox(
                        height: 320,
                        child: PageView.builder(
                          controller: _pageController,
                          itemCount: dummyEstaciones.length,
                          onPageChanged: (index) {
                            setState(() => _selectedIndex = index);
                          },
                          itemBuilder: (context, index) {
                            return StationCard(station: dummyEstaciones[index]);
                          },
                        ),
                      ),
      
                      const SizedBox(height: 15),
                      _buildStationSelectorRow(),
      
                      const SizedBox(height: 30),
                      _buildSectionTitle(
                        'Nuestros ',
                        'Programas',
                        showSeeAll: true,
                      ),
                      const SizedBox(height: 15),
                      const ProgramCarousel(),
                      const SizedBox(height: 15),
                      _buildAdsPrograms(),
                      const SizedBox(height: 15),
                      const SizedBox(height: 15),
                      _buildSectionTitle('Síguenos por aquí ', 'también'),
                      _buildSocialGrid(),
                      const SizedBox(height: 15),
                    ],
                  ),
                ),
              ),
      
              Positioned(top: 0, left: 0, right: 0, child: _buildTopBanner()),
              ],
            ),
          ),
        ),
      ),
      Positioned(
        bottom: 15,
        left: 0,
        right: 0,
        child: Container(
          child: Material(
            type: MaterialType.transparency,
            child: _buildFloatingControls(dummyEstaciones[_selectedIndex]),
          )
        )
      ),
      ],
    );
  }

  Widget _buildStationSelectorRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(dummyEstaciones.length, (index) {
        final station = dummyEstaciones[index];
        bool isSelected = _selectedIndex == index;

        return GestureDetector(
          onTap: () {
            _pageController.animateToPage(
              index,
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
            );
          },
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? appYellow : Colors.transparent,
                width: 1.5,
              ),
            ),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: Colors.black,
              backgroundImage: NetworkImage(station.imageUrl),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildTopBanner() {
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
        height: 90,
        width: 382,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
          color: appYellow,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(15),
            topRight: Radius.circular(15),
            bottomLeft: Radius.circular(15),
            bottomRight: Radius.circular(15),
          ),
        ),
        child: Row(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Builder(
                builder: (context) {
                  return IconButton(
                    icon: const Icon(Icons.menu, color: Colors.black),
                    onPressed: () {
                      Scaffold.of(context).openDrawer();
                    },
                  );
                }
              ),
            ),
            const Spacer(),
            const Text(
              "Radioactiva TX",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingControls(StationModel station) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 20, bottom: 10),
          child: FloatingActionButton(
            backgroundColor: appYellow,
            onPressed: () {},
            child: const Icon(Icons.shopping_cart, color: Colors.black),
          ),
        ),
        MiniPlayer(initialStation: station),
      ],
    );
  }

  Widget _buildSectionTitle(
    String normalText,
    String yellowText, {
    bool showSeeAll = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          RichText(
            text: TextSpan(
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.bodyLarge?.color,
              ),
              children: [
                TextSpan(text: normalText),
                TextSpan(
                  text: yellowText,
                  style: const TextStyle(color: appYellow),
                ),
              ],
            ),
          ),
          if (showSeeAll)
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const OnboardingScreen()),
                );
              },
              child: Text(
                'Ver Todos',
                style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color, decoration: TextDecoration.underline),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAdsPrograms() {
    return CarouselSlider.builder(
      itemCount: dummyAnuncios.length,
      itemBuilder: (context, index, realIndex) {
        final imageUrl = dummyAnuncios[index];
        return _cardImageBanner(imageUrl);
      },
      options: CarouselOptions(
        height: 250,
        enlargeCenterPage: true,
        autoPlay: true,
        aspectRatio: 16 / 9,
        viewportFraction: 0.98,
        enableInfiniteScroll: true,
      ),
    );
  }

  Widget _cardImageBanner(String imageUrl) {
    return Container(
      height: 220,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: Stack(
          children: [
            // Imagen de fondo
            Positioned.fill(
              child: Image.network(imageUrl, fit: BoxFit.cover),
            ),
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                child: Container(color: Colors.black.withOpacity(0.1)),
              ),
            ),
            // Imagen principal
            Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Image.network(imageUrl, fit: BoxFit.contain),
              ),
            ),
            // Icono de link
            Positioned(
              top: 15,
              right: 15,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black45,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.open_in_new, color: Colors.white, size: 20),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _socialButton({
    required FaIconData icon, 
    required List<Color> colors, 
    required VoidCallback onTap
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(5),
        width: 65,
        height: 55,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: LinearGradient(
            colors: colors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: FaIcon(icon, color: Colors.white, size: 20),
        ),
      ),
    );
  }

  Widget _buildSocialGrid() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Wrap(
          spacing: 15, // Espacio horizontal
          runSpacing: 15, // Espacio vertical
          alignment: WrapAlignment.center,
          children: [
            _socialButton(
              icon: FontAwesomeIcons.instagram,
              colors: [Color(0xFFF58529), Color(0xFFDD2A7B), Color(0xFF8134AF)],
              onTap: () {
                AppProvider.abrirInstagram("radioactivatx");
              },
            ),
            _socialButton(
              icon: FontAwesomeIcons.facebookF,
              colors: [Color(0xFF1877F2), Color(0xFF0052D4)],
              onTap: () {
                AppProvider.abrirFacebook("radioactivatx89.9");
              },
            ),
            _socialButton(
              icon: FontAwesomeIcons.xTwitter, // El logo de X
              colors: [Colors.black, Colors.black87],
              onTap: () {
                AppProvider.abrirX("RadioactivaTx");
              },
            ),
            _socialButton(
              icon: FontAwesomeIcons.youtube,
              colors: [Color(0xFFFF0000), Color(0xFFCC0000)],
              onTap: () {
                AppProvider.abrirYouTube("@RadioactivaTX");
              },
            ),
            _socialButton(
              icon: FontAwesomeIcons.tiktok,
              colors: [Color(0xFF25F4EE), Color(0xFF000000), Color(0xFFFE2C55)],
              onTap: () {
                AppProvider.abrirTikTok("@radioactiva.tx");
              },
            ),
            _socialButton(
              icon: FontAwesomeIcons.phone, // Icono estándar
              colors: [Color(0xFF2196F3), Color(0xFF00BCD4)],
              onTap: () {
                AppProvider.abrirTelefono("+524141199003");
              },
            ),
            _socialButton(
              icon: FontAwesomeIcons.globe,
              colors: [Color(0xFFFF9800), Color(0xFFFF5722)],
              onTap: () {
                AppProvider.abrirSitioWeb("www.radioactivatx.org/");
              },
            ),
          ],
        ),
      ),
    );
  }
}
