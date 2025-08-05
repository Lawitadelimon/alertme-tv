import 'package:alertme_tv/contact.dart';
import 'package:flutter/material.dart';

class InfoPage extends StatefulWidget {
  const InfoPage({super.key});

  @override
  State<InfoPage> createState() => _InfoPageState();
}

class _InfoPageState extends State<InfoPage> {
  int _selectedIndex = 1;
  final Color greenPastel = const Color(0xFF82FF78);
  final Color greenMilitary = const Color(0xFF33693C);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    double scale(double base) => base * (screenWidth / 1920);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/fondo.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          color: greenMilitary.withOpacity(0.8),
          child: SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  pinned: true,
                  backgroundColor: greenMilitary.withOpacity(0.95),
                  elevation: 6,
                  leading: IconButton(
                    icon: Icon(Icons.arrow_back, size: scale(40)),
                    color: greenPastel,
                    onPressed: () => Navigator.pop(context),
                  ),
                  title: Text(
                    'AlertMe',
                    style: TextStyle(
                      fontSize: scale(44),
                      fontWeight: FontWeight.w900,
                      color: greenPastel,
                      letterSpacing: 3,
                      shadows: const [
                        Shadow(
                          blurRadius: 4,
                          color: Colors.black54,
                          offset: Offset(2, 2),
                        ),
                      ],
                    ),
                  ),
                  actions: [
                    _navItem(label: 'Inicio', index: 0, onTap: () {
                      setState(() => _selectedIndex = 0);
                      Navigator.pop(context);
                    }, scale: scale),
                    _navItem(label: 'Cómo funciona', index: 1, onTap: () {
                      setState(() => _selectedIndex = 1);
                    }, scale: scale),
                    _navItem(label: 'Contacto', index: 2, onTap: () {
                      setState(() => _selectedIndex = 2);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ContactPage()),
                      );
                    }, scale: scale),
                    SizedBox(width: scale(40)),
                  ],
                  expandedHeight: scale(100),
                  toolbarHeight: scale(100),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: scale(100),
                      vertical: scale(60),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Text(
                            '¿Cómo funciona AlertMe?',
                            style: TextStyle(
                              fontSize: scale(80),
                              fontWeight: FontWeight.bold,
                              color: greenPastel,
                              letterSpacing: 2,
                              shadows: const [
                                Shadow(
                                  blurRadius: 8,
                                  color: Colors.black54,
                                  offset: Offset(3, 3),
                                ),
                              ],
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        SizedBox(height: scale(60)),
                        _infoRow(
                          icon: Icons.favorite,
                          text:
                              'Detectamos signos vitales anormales mediante sensores del smartwatch que llevas puesto. Si algo no va bien, ¡Nos activamos!',
                          scale: scale,
                        ),
                        _infoRow(
                          icon: Icons.timer,
                          text:
                              'Tienes 10 segundos para cancelar la alerta de tu smartwatch, en caso de que no sea una emergencia real, o simplemente te hayas quitado tu dispositivo.',
                          scale: scale,
                        ),
                        _infoRow(
                          icon: Icons.location_on,
                          text:
                              'Si no se cancela, se envía automáticamente tu ubicación a los contactos de emergencia que hayas configurado.',
                          scale: scale,
                        ),
                        SizedBox(height: scale(60)),
                        Center(
                          child: Text(
                            '¡Con AlertMe, siempre a salvo, siempre alerta!',
                            style: TextStyle(
                              fontSize: scale(48),
                              fontWeight: FontWeight.w600,
                              fontStyle: FontStyle.italic,
                              color: greenPastel,
                              shadows: const [
                                Shadow(
                                  blurRadius: 5,
                                  color: Colors.black38,
                                  offset: Offset(2, 2),
                                ),
                              ],
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        SizedBox(height: scale(80)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem({
    required String label,
    required int index,
    required VoidCallback onTap,
    required double Function(double) scale,
  }) {
    final bool isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: scale(30), vertical: scale(16)),
        margin: EdgeInsets.symmetric(horizontal: scale(10)),
        decoration: isSelected
            ? BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: greenPastel,
                    width: 4,
                  ),
                ),
              )
            : null,
        child: Text(
          label,
          style: TextStyle(
            fontSize: scale(32),
            color: isSelected ? greenPastel : Colors.white70,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            letterSpacing: 2,
            shadows: const [
              Shadow(
                blurRadius: 4,
                color: Colors.black38,
                offset: Offset(1, 1),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow({
    required IconData icon,
    required String text,
    required double Function(double) scale,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: scale(30)),
      padding: EdgeInsets.all(scale(30)),
      decoration: BoxDecoration(
        color: Colors.greenAccent.withOpacity(0.2),
        borderRadius: BorderRadius.circular(scale(20)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: greenPastel,
            size: scale(50),
            shadows: const [
              Shadow(
                blurRadius: 6,
                color: Colors.black45,
                offset: Offset(2, 2),
              )
            ],
          ),
          SizedBox(width: scale(40)),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: scale(36),
                color: Colors.white,
                fontWeight: FontWeight.w400,
                height: 1.6,
                shadows: const [
                  Shadow(
                    blurRadius: 3,
                    color: Colors.black38,
                    offset: Offset(1, 1),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
