import 'package:flutter/material.dart';
import 'package:menudraw/src/pantallaprincipal.dart';

class PantallaRecompensas extends StatelessWidget {
  const PantallaRecompensas({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Mis Recompensas",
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
              // Puntos y nivel
              Card(
                color: Color(0xFFD7CCC8),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Nivel Gold",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF5D4037),
                                ),
                              ),
                              Text(
                                "128 puntos",
                                style: TextStyle(
                                  color: Color(0xFF8D6E63),
                                ),
                              ),
                            ],
                          ),
                          Icon(Icons.emoji_events, size: 40, color: Colors.amber),
                        ],
                      ),
                      SizedBox(height: 15),
                      LinearProgressIndicator(
                        value: 0.64,
                        backgroundColor: Color(0xFFBCAAA4),
                        valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF8B4513)),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "64% hacia el siguiente nivel",
                        style: TextStyle(
                          color: Color(0xFF8D6E63),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),

              // Recompensas disponibles
              Text(
                "Recompensas Disponibles",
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
                    _buildRewardItem("Café Gratis", "50 puntos", Icons.coffee, true),
                    _buildRewardItem("Postre Gratis", "75 puntos", Icons.cake, true),
                    _buildRewardItem("Descuento 25%", "100 puntos", Icons.local_offer, true),
                    _buildRewardItem("Taza Exclusiva", "150 puntos", Icons.emoji_events, false),
                    _buildRewardItem("Clase de Barista", "200 puntos", Icons.school, false),
                  ],
                ),
              ),

              // Botón para volver al inicio principal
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

  Widget _buildRewardItem(String title, String points, IconData icon, bool available) {
    return Card(
      margin: EdgeInsets.only(bottom: 10),
      color: Color(0xFFD7CCC8),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: available ? Color(0xFF8B4513) : Color(0xFFBCAAA4),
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
          points,
          style: TextStyle(color: Color(0xFF8D6E63)),
        ),
        trailing: available
            ? ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFA0522D),
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                ),
                child: Text("Canjear"),
              )
            : Text(
                "No disponible",
                style: TextStyle(
                  color: Color(0xFF8D6E63),
                  fontStyle: FontStyle.italic,
                ),
              ),
      ),
    );
  }
}