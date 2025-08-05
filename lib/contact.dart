import 'package:flutter/material.dart';
import 'package:alertme_tv/contact.dart';
class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  int _selectedIndex = 2; 
  final Color greenPastel = const Color(0xFF82FF78);
  final Color greenMilitary = const Color(0xFF33693C);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    double scale(double base) => base * (screenWidth / 1920);

    return Scaffold(
      body: Container(
        height: screenHeight,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/logoInnova.png'),
            fit: BoxFit.contain,
            alignment: Alignment.center,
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
                    'Contacto',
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
                      Navigator.pop(context);
                    }, scale: scale),
                    _navItem(label: 'Contacto', index: 2, onTap: () {
                      setState(() => _selectedIndex = 2);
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
                            '¿Tienes alguna pregunta o sugerencia?',
                            style: TextStyle(
                              fontSize: scale(60),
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
                        SizedBox(height: scale(30)),
                        Center(
                          child: Text(
                            'En Innova System nos preocupamos por tu salud, somos un equipo comprometido con tu bienestar, si tienes algún problema con tus aplicaciones, no dudes en contactarnos o simplemente dejar tu opinión.',
                            style: TextStyle(
                              fontSize: scale(36),
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                              height: 1.5,
                              letterSpacing: 1,
                              shadows: const [
                                Shadow(
                                  blurRadius: 4,
                                  color: Colors.black38,
                                  offset: Offset(1, 1),
                                ),
                              ],
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        SizedBox(height: scale(40)),
                        _contactInfo(
                          icon: Icons.email,
                          label: 'Email:',
                          value: 'innovasystemalertme@gmail.com',
                          scale: scale,
                        ),
                        _contactInfo(
                          icon: Icons.phone,
                          label: 'Teléfono:',
                          value: '2471084653',
                          scale: scale,
                        ),
                        _contactInfo(
                          icon: Icons.location_on,
                          label: 'Dirección:',
                          value: 'Universidad Tecnológica de Tlaxcala, El Carmen Xalpatlahuaya',
                          scale: scale,
                        ),
                        SizedBox(height: scale(60)),
                        Center(
                          child: Text(
                            '¡Estamos aquí para ayudarte!',
                            style: TextStyle(
                              fontSize: scale(40),
                              fontStyle: FontStyle.italic,
                              color: greenPastel,
                              shadows: const [
                                Shadow(
                                  blurRadius: 4,
                                  color: Colors.black45,
                                  offset: Offset(2, 2),
                                ),
                              ],
                            ),
                          ),
                        ),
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

  Widget _contactInfo({
    required IconData icon,
    required String label,
    required String value,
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: scale(32),
                    color: greenPastel,
                    fontWeight: FontWeight.bold,
                    shadows: const [
                      Shadow(
                        blurRadius: 3,
                        color: Colors.black38,
                        offset: Offset(1, 1),
                      )
                    ],
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: scale(32),
                    color: Colors.white,
                    shadows: const [
                      Shadow(
                        blurRadius: 3,
                        color: Colors.black38,
                        offset: Offset(1, 1),
                      )
                    ],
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
