import 'package:flutter/material.dart';
import 'package:menudraw/src/pantallaprincipal.dart';

class PantallaAyuda extends StatelessWidget {
  const PantallaAyuda({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Centro de Ayuda",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Color(0xFF8B4513),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Container(
        color: Color(0xFFEFEBE9),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header de ayuda
              Card(
                color: Color(0xFFD7CCC8),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Icon(Icons.help_center, size: 50, color: Color(0xFF8B4513)),
                      SizedBox(height: 10),
                      Text(
                        "¿En qué podemos ayudarte?",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF5D4037),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Encuentra respuestas a las preguntas más frecuentes",
                        style: TextStyle(
                          color: Color(0xFF8D6E63),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),

              // Preguntas frecuentes
              Text(
                "Preguntas Frecuentes",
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
                    _buildFAQItem(
                      "¿Cómo realizo un pedido?",
                      "Selecciona los productos del menú, agrega al carrito y procede al pago.",
                    ),
                    _buildFAQItem(
                      "¿Puedo modificar mi pedido?",
                      "Sí, puedes modificar tu pedido antes de que comience la preparación.",
                    ),
                    _buildFAQItem(
                      "¿Qué métodos de pago aceptan?",
                      "Aceptamos tarjetas de crédito/débito, PayPal y efectivo en tienda.",
                    ),
                    _buildFAQItem(
                      "¿Cómo uso mis puntos de recompensa?",
                      "Los puntos se canjean automáticamente al realizar un pedido elegible.",
                    ),
                    _buildFAQItem(
                      "¿Puedo pedir para llevar?",
                      "Sí, ofrecemos servicio para llevar en todas nuestras tiendas.",
                    ),
                  ],
                ),
              ),

              // Contacto de soporte
              Card(
                color: Color(0xFFD7CCC8),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        "¿No encuentras lo que buscas?",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF5D4037),
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildContactOption(Icons.chat, "Chat en vivo"),
                          _buildContactOption(Icons.email, "Email"),
                          _buildContactOption(Icons.phone, "Llamar"),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Botón para volver al inicio principal
              SizedBox(height: 10),
              Container(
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

  Widget _buildFAQItem(String question, String answer) {
    return Card(
      margin: EdgeInsets.only(bottom: 10),
      color: Color(0xFFD7CCC8),
      child: ExpansionTile(
        title: Text(
          question,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: Color(0xFF5D4037),
          ),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              answer,
              style: TextStyle(
                color: Color(0xFF8D6E63),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactOption(IconData icon, String text) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Color(0xFF8B4513),
          child: Icon(icon, color: Colors.white),
        ),
        SizedBox(height: 5),
        Text(
          text,
          style: TextStyle(
            color: Color(0xFF5D4037),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}