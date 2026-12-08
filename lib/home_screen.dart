import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

import 'catalogo_screen.dart';
import 'carrito_screen.dart';
import 'perfil_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Colores originales de Market Premium
  static const Color azul = Color(0xFF00A2FF);
  static const Color dorado = Color(0xFFD4AF37);
  static const Color fondo = Color(0xFF111111);

  void abrirPantalla(BuildContext context, Widget pantalla) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => pantalla,
      ),
    );
  }

  Future<void> cerrarSesion(BuildContext context) async {
    final bool? salir = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: fondo,
          title: const Text(
            "Cerrar sesión",
            style: TextStyle(color: azul),
          ),
          content: const Text(
            "¿Está seguro que desea cerrar sesión?",
            style: TextStyle(color: Colors.white),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text(
                "Cancelar",
                style: TextStyle(color: dorado),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text("Salir"),
            ),
          ],
        );
      },
    );

    if (salir == true && context.mounted) {
      Navigator.popUntil(
        context,
            (route) => route.isFirst,
      );
    }
  }

  // Menú para pantallas grandes
  Widget menuEscritorio(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextButton(
          onPressed: () {},
          child: const Text(
            "INICIO",
            style: TextStyle(
              color: azul,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        TextButton(
          onPressed: () {
            abrirPantalla(
              context,
              const CatalogoScreen(),
            );
          },
          child: const Text(
            "CATÁLOGO",
            style: TextStyle(color: Colors.white),
          ),
        ),
        TextButton(
          onPressed: () {
            abrirPantalla(
              context,
              const CarritoScreen(),
            );
          },
          child: const Text(
            "CARRITO",
            style: TextStyle(color: Colors.white),
          ),
        ),
        TextButton(
          onPressed: () {
            abrirPantalla(
              context,
              const PerfilScreen(),
            );
          },
          child: const Text(
            "PERFIL",
            style: TextStyle(color: Colors.white),
          ),
        ),
        TextButton(
          onPressed: () {
            cerrarSesion(context);
          },
          child: const Text(
            "CERRAR SESIÓN",
            style: TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  // Menú desplegable para celulares
  Widget menuCelular(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(
        Icons.menu,
        color: azul,
        size: 30,
      ),
      color: const Color(0xFF222222),
      onSelected: (opcion) {
        switch (opcion) {
          case "catalogo":
            abrirPantalla(
              context,
              const CatalogoScreen(),
            );
            break;

          case "carrito":
            abrirPantalla(
              context,
              const CarritoScreen(),
            );
            break;

          case "perfil":
            abrirPantalla(
              context,
              const PerfilScreen(),
            );
            break;

          case "salir":
            cerrarSesion(context);
            break;
        }
      },
      itemBuilder: (context) => const [
        PopupMenuItem(
          value: "inicio",
          child: Text(
            "INICIO",
            style: TextStyle(color: azul),
          ),
        ),
        PopupMenuItem(
          value: "catalogo",
          child: Text(
            "CATÁLOGO",
            style: TextStyle(color: Colors.white),
          ),
        ),
        PopupMenuItem(
          value: "carrito",
          child: Text(
            "CARRITO",
            style: TextStyle(color: Colors.white),
          ),
        ),
        PopupMenuItem(
          value: "perfil",
          child: Text(
            "PERFIL",
            style: TextStyle(color: Colors.white),
          ),
        ),
        PopupMenuItem(
          value: "salir",
          child: Text(
            "CERRAR SESIÓN",
            style: TextStyle(color: Colors.red),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,

      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: Colors.black,
        automaticallyImplyLeading: false,

        title: LayoutBuilder(
          builder: (context, constraints) {
            final bool esCelular =
                MediaQuery.sizeOf(context).width < 800;

            return Row(
              children: [
                Image.asset(
                  'assets/images/logo.png',
                  height: esCelular ? 50 : 60,
                ),

                const Spacer(),

                if (!esCelular)
                  menuEscritorio(context),

                if (esCelular)
                  menuCelular(context),
              ],
            );
          },
        ),
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          final double ancho = constraints.maxWidth;

          final bool esCelular = ancho < 600;

          final double margen = esCelular ? 15 : 30;

          final double alturaLogo =
          esCelular ? 110 : 140;

          final double tamanoTitulo =
          ancho < 350 ? 20 : (esCelular ? 24 : 30);

          final double alturaCarrusel =
          esCelular ? 190 : 300;

          return SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 1200,
                ),

                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: margen,
                    vertical: 20,
                  ),

                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Logo principal
                      Image.asset(
                        'assets/images/logo.png',
                        height: alturaLogo,
                        fit: BoxFit.contain,
                      ),

                      const SizedBox(height: 20),

                      // Título adaptable
                      Text(
                        "BIENVENIDO A MARKET PREMIUM",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: azul,
                          fontSize: tamanoTitulo,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        "Tu mundo, sin límites",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: dorado,
                          fontSize: 18,
                          fontStyle: FontStyle.italic,
                        ),
                      ),

                      const SizedBox(height: 30),

                      // Carrusel responsive
                      CarouselSlider(
                        options: CarouselOptions(
                          height: alturaCarrusel,
                          autoPlay: true,
                          autoPlayInterval:
                          const Duration(seconds: 3),
                          enlargeCenterPage: true,
                          viewportFraction:
                          esCelular ? 0.95 : 0.80,
                        ),

                        items: [
                          "assets/images/banner1.jpg",
                          "assets/images/banner2.jpg",
                          "assets/images/banner3.jpg",
                        ].map((imagen) {
                          return ClipRRect(
                            borderRadius:
                            BorderRadius.circular(20),

                            child: SizedBox(
                              width: double.infinity,

                              child: Image.asset(
                                imagen,
                                fit: BoxFit.contain,
                              ),
                            ),
                          );
                        }).toList(),
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}