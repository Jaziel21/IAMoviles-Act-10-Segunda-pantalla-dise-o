import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const LibreriaAJMG());
}

class LibreriaAJMG extends StatelessWidget {
  const LibreriaAJMG({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        // Usamos Roboto como base para el cuerpo del texto
        textTheme: GoogleFonts.robotoTextTheme(Theme.of(context).textTheme),
      ),
      home: const PantallaConfirmacion(),
    );
  }
}

class PantallaConfirmacion extends StatelessWidget {
  const PantallaConfirmacion({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // Azul Medianoche
      appBar: AppBar(
        leading: const Icon(Icons.chevron_left, color: Color(0xFFF1C40F), size: 30),
        title: Text(
          'CARRITO',
          style: GoogleFonts.oswald(
            color: Colors.white,
            fontWeight: FontWeight.w300,
            letterSpacing: 4,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF1E293B),
        elevation: 10,
      ),
      body: Column(
        children: [
          const SizedBox(height: 40),

          // SECCIÓN MENSAJE DE ÉXITO
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                const Icon(Icons.check_circle_outline, color: Color(0xFF2ECC71), size: 40),
                const SizedBox(width: 15),
                Expanded(
                  child: Text(
                    'Compra realizada con éxito!',
                    style: GoogleFonts.oswald(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
          const Divider(color: Colors.white10, indent: 20, endIndent: 20),
          const SizedBox(height: 20),

          // TARJETA DEL LIBRO COMPRADO
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(12),
                border: const Border(left: BorderSide(color: Color(0xFFF1C40F), width: 4)),
              ),
              child: Row(
                children: [
                  // IMAGEN USANDO PICSUM (Como en tu ejemplo)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Image.network(
                      'https://picsum.photos/seed/book1/200/300', // Imagen garantizada
                      height: 90,
                      width: 60,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 20),
                  // DETALLES DEL LIBRO
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hábitos Atómicos'.toUpperCase(),
                          style: GoogleFonts.oswald(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Text(
                          'James Clear',
                          style: TextStyle(color: Colors.white54, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 30),

          // TOTAL PAGADO
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Total pagado: \$250',
                style: GoogleFonts.oswald(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ),
          ),

          const Spacer(), // Empuja el botón al fondo

          // BOTÓN VOLVER AL INICIO
          Padding(
            padding: const EdgeInsets.fromLTRB(30, 30, 30, 20),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF1C40F), // Dorado AJMG
                  foregroundColor: const Color(0xFF0F172A),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () {
                  // Aquí iría la lógica para volver
                },
                child: Text(
                  'VOLVER AL INICIO',
                  style: GoogleFonts.oswald(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    letterSpacing: 2,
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