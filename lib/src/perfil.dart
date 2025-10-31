import 'package:flutter/material.dart';
import 'package:menudraw/src/pantallaprincipal.dart';

class PantallaPerfil extends StatelessWidget {
  const PantallaPerfil({Key? key}) : super(key: key);

  // Método para construir el header del perfil
  Widget _buildProfileHeader() {
    return Card(
      color: Color(0xFFD7CCC8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Color(0xFF8B4513),
              child: ClipOval(
                child: Image.asset(
                  "images/cafe.png",
                  fit: BoxFit.cover,
                  width: 100,
                  height: 100,
                ),
              ),
            ),
            SizedBox(height: 15),
            Text(
              "Doménica Espinosa",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5D4037),
              ),
            ),
            SizedBox(height: 5),
            Text(
              "ddi.espinosa@yavirac.edu.ec",
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF8D6E63),
              ),
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildProfileStat("128", "Tazas"),
                _buildProfileStat("12", "Puntos"),
                _buildProfileStat("Gold", "Nivel"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF8B4513),
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Color(0xFF8D6E63),
          ),
        ),
      ],
    );
  }

  Widget _buildStatsGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 15,
      mainAxisSpacing: 15,
      children: [
        _buildStatItem(Icons.local_cafe, "Esta semana", "8 tazas"),
        _buildStatItem(Icons.emoji_events, "Logros", "5 completados"),
        _buildStatItem(Icons.favorite, "Favoritos", "12 bebidas"),
        _buildStatItem(Icons.card_giftcard, "Recompensas", "3 disponibles"),
      ],
    );
  }

  Widget _buildStatItem(IconData icon, String title, String value) {
    return Card(
      color: Color(0xFFD7CCC8),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Color(0xFF8B4513), size: 30),
            SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                color: Color(0xFF5D4037),
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
            Text(
              value,
              style: TextStyle(
                color: Color(0xFF8B4513),
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Mi Perfil",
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
        child: ListView(
          padding: EdgeInsets.all(16),
          children: [
            // Header del perfil
            _buildProfileHeader(),
            SizedBox(height: 30),

            // Estadísticas del usuario
            Text(
              "Mis Estadísticas",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5D4037),
              ),
            ),
            SizedBox(height: 15),
            _buildStatsGrid(),
            SizedBox(height: 30),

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
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}