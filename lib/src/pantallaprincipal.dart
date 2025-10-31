import 'package:flutter/material.dart';
import 'package:menudraw/src/navbar.dart';

class PantallaPrincipal extends StatelessWidget {
  const PantallaPrincipal({Key? key}) : super(key: key);

  // Método para construir tarjetas de estadísticas
  Widget _buildStatCard(String title, String value, IconData icon) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Color(0xFFD7CCC8),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: Color(0xFF8B4513), size: 30),
          SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF5D4037),
            ),
          ),
          Text(
            title,
            style: TextStyle(
              color: Color(0xFF8D6E63),
            ),
          ),
        ],
      ),
    );
  }

  // Método para construir tarjetas de acción
  Widget _buildActionCard(String title, IconData icon, Color color) {
    return Card(
      color: Color(0xFFD7CCC8),
      elevation: 3,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 40),
            SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                color: Color(0xFF5D4037),
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: NavBar(),
      appBar: AppBar(
        title: Text(
          "Coffee App",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF8B4513),
      ),
      body: Container(
        color: const Color(0xFFEFEBE9),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Color(0xFFD7CCC8),
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Icon(Icons.coffee, size: 60, color: Color(0xFF8B4513)),
                    SizedBox(height: 10),
                    Text(
                      "Bienvenido a Coffee App",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF5D4037),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Tu aplicación favorita para gestionar tu café diario",
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF8D6E63),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),

              // Estadísticas rápidas
              Text(
                "Estadísticas del Día",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5D4037),
                ),
              ),
              SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard("Tazas hoy", "2", Icons.coffee),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: _buildStatCard("Minutos", "15", Icons.timer),
                  ),
                ],
              ),
              SizedBox(height: 30),

              // Acciones rápidas
              Text(
                "Acciones Rápidas",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5D4037),
                ),
              ),
              SizedBox(height: 15),
              Container(
                height: 200,
                child: GridView.count(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  children: [
                    _buildActionCard("Nuevo Café", Icons.add_circle, Color(0xFFA0522D)),
                    _buildActionCard("Historial", Icons.history, Color(0xFF8B4513)),
                    _buildActionCard("Favoritos", Icons.favorite, Color(0xFFA0522D)),
                    _buildActionCard("Configuración", Icons.settings, Color(0xFF8B4513)),
                  ],
                ),
              ),
              SizedBox(height: 20),

              // Información adicional
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Color(0xFFD7CCC8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Consejo del Día",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF5D4037),
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Toma tu primera taza de café antes de las 10 AM para maximizar sus beneficios sin afectar tu sueño.",
                      style: TextStyle(
                        color: Color(0xFF8D6E63),
                      ),
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Color(0xFF8B4513),
        child: Icon(Icons.coffee, color: Colors.white),
      ),
    );
  }
}