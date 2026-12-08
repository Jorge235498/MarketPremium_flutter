import 'package:flutter/material.dart';
import 'data_store.dart';

class CatalogoScreen extends StatelessWidget {
  const CatalogoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111111),

      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          "Catálogo Premium",
          style: TextStyle(
            color: Color(0xFF00A2FF),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {

          // Ancho disponible de la pantalla
          double ancho = constraints.maxWidth;

          // Cantidad de columnas según el dispositivo
          int columnas;

          if (ancho < 350) {
            columnas = 1;
          } else if (ancho < 700) {
            columnas = 2;
          } else if (ancho < 1100) {
            columnas = 3;
          } else {
            columnas = 4;
          }

          // Espaciado adaptable
          double espacio = ancho < 600 ? 10 : 15;

          // Margen adaptable
          double margen = ancho < 600 ? 10 : 20;

          // Ancho real de cada tarjeta
          double anchoTarjeta =
              (ancho - (margen * 2) -
                  (espacio * (columnas - 1))) / columnas;

          return Padding(
            padding: EdgeInsets.all(margen),

            child: GridView.count(
              crossAxisCount: columnas,
              crossAxisSpacing: espacio,
              mainAxisSpacing: espacio,

              // Altura suficiente para imagen, texto y botón
              mainAxisExtent: anchoTarjeta < 190 ? 290 : 340,

              children: [

                producto(
                  context,
                  "Nike Air Max",
                  "299.900",
                  "assets/images/nike.jpg",
                ),

                producto(
                  context,
                  "Adidas Forum",
                  "259.900",
                  "assets/images/adidas.jpg",
                ),

                producto(
                  context,
                  "Jordan 1",
                  "399.900",
                  "assets/images/jordan.jpg",
                ),

                producto(
                  context,
                  "Puma RS-X",
                  "219.900",
                  "assets/images/puma.jpg",
                ),

                producto(
                  context,
                  "Gaming Headset",
                  "189.900",
                  "assets/images/headset.jpg",
                ),

                producto(
                  context,
                  "Smart Watch",
                  "449.900",
                  "assets/images/watch.jpg",
                ),

              ],
            ),
          );
        },
      ),
    );
  }

  Widget producto(
      BuildContext context,
      String nombre,
      String precio,
      String imagen,
      ) {

    return Container(
      padding: const EdgeInsets.all(10),

      decoration: BoxDecoration(
        color: Colors.black54,

        borderRadius: BorderRadius.circular(20),

        border: Border.all(
          color: const Color(0xFFD4AF37),
        ),
      ),

      child: Column(
        children: [

          // Imagen adaptable
          Expanded(
            child: SizedBox(
              width: double.infinity,

              child: Image.asset(
                imagen,
                fit: BoxFit.contain,
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Nombre del producto
          Text(
            nombre,
            textAlign: TextAlign.center,

            maxLines: 2,
            overflow: TextOverflow.ellipsis,

            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 8),

          // Precio
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              "\$$precio",

              style: const TextStyle(
                color: Color(0xFFD4AF37),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Botón adaptable
          SizedBox(
            width: double.infinity,

            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                const Color(0xFF00A2FF),

                foregroundColor: Colors.white,

                padding: const EdgeInsets.symmetric(
                  horizontal: 4,
                  vertical: 12,
                ),

                shape: RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(12),
                ),
              ),

              onPressed: () {

                DataStore.carrito.add({
                  "nombre": nombre,
                  "precio": precio,
                  "imagen": imagen,
                });

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  SnackBar(
                    content: Text(
                      "$nombre agregado al carrito",
                    ),

                    backgroundColor: Colors.green,
                  ),
                );
              },

              child: const FittedBox(
                fit: BoxFit.scaleDown,

                child: Text(
                  "Agregar al carrito",

                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}