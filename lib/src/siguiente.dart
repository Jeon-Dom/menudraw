import 'package:flutter/material.dart';
import 'package:menudraw/src/pantallaprincipal.dart';

class PantallaSiguiente extends StatelessWidget {
  const PantallaSiguiente({Key? key}) : super(key: key);

  // Método para construir el header informativo
  Widget _buildInfoHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xFF8B4513),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Icon(Icons.school, size: 50, color: Colors.white),
          SizedBox(height: 15),
          Text(
            "Academia del Café",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 10),
          Text(
            "Mejora tus habilidades y conocimientos sobre el mundo del café con nuestros tutoriales exclusivos",
            style: TextStyle(
              fontSize: 16,
              color: Colors.white70,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // Método para construir tarjetas de tutorial
  Widget _buildTutorialCard(String title, String description, IconData icon) {
    return Card(
      margin: EdgeInsets.only(bottom: 15),
      color: Color(0xFFD7CCC8),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Color(0xFF8B4513),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF5D4037),
          ),
        ),
        subtitle: Text(
          description,
          style: TextStyle(color: Color(0xFF8D6E63)),
        ),
        trailing: Icon(Icons.arrow_forward_ios, color: Color(0xFF8B4513)),
        onTap: () {},
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Descubre Más",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF8B4513),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Container(
        color: const Color(0xFFEFEBE9),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header informativo
              _buildInfoHeader(),
              SizedBox(height: 25),

              // Sección de tutoriales
              Text(
                "Aprende sobre Café",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5D4037),
                ),
              ),
              SizedBox(height: 15),
              Expanded(
                child: ListView(
                  children: [
                    _buildTutorialCard(
                      "Preparación de Espresso Perfecto",
                      "Aprende los secretos para un espresso ideal",
                      Icons.coffee_maker,
                    ),
                    _buildTutorialCard(
                      "Arte Latte Básico",
                      "Técnicas simples para decorar tu café",
                      Icons.brush,
                    ),
                    _buildTutorialCard(
                      "Cata de Café",
                      "Cómo apreciar los sabores del café",
                      Icons.emoji_food_beverage,
                    ),
                  ],
                ),
              ),

              // Botón de acción
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.explore, color: Color(0xFF5D4037)),
                  label: const Text(
                    "Explorar Todos los Tutoriales",
                    style: TextStyle(color: Color(0xFF5D4037)),
                  ),
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD7CCC8),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),

              // Botón para volver al inicio principal
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: Icon(Icons.home, color: Color(0xFF5D4037)),
                  label: Text("Volver al Inicio Principal"),
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => PantallaPrincipal()),
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFD7CCC8),
                    padding: EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}