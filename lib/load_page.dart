import 'package:flutter/material.dart';
import 'package:alertme_tv/infopage.dart';

void main() {
  runApp(const AlertMeApp());
}

class AlertMeApp extends StatelessWidget {
  const AlertMeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AlertMe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Roboto'),
      home: const WelcomePage(),
    );
  }
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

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
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: scale(100)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/logo.png',
                  width: scale(240),
                  height: scale(240),
                ),
                SizedBox(height: scale(50)),

                Text(
                  '¡Bienvenido a AlertMe!',
                  style: TextStyle(
                    fontSize: scale(72),
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.5,
                    shadows: [
                      Shadow(
                        blurRadius: 10,
                        color: Colors.black.withOpacity(0.6),
                        offset: const Offset(2, 2),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: scale(30)),

                Text(
                  'Tu seguridad es nuestra prioridad.\n'
                  'Monitorea tus signos vitales y envía alertas en tiempo real.',
                  style: TextStyle(
                    fontSize: scale(36),
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                    height: 1.5,
                    shadows: [
                      Shadow(
                        blurRadius: 5,
                        color: Colors.black.withOpacity(0.5),
                        offset: const Offset(1, 1),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: scale(80)),

                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const InfoPage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      horizontal: scale(100),
                      vertical: scale(30),
                    ),
                    backgroundColor: Colors.green, 
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(scale(50)),
                    ),
                    elevation: 10,
                  ),
                  child: Text(
                    'Ver mas información',
                    style: TextStyle(
                      fontSize: scale(32),
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.2,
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
}
