import 'package:flutter/material.dart';
import 'package:menudraw/src/pantallaprincipal.dart';

class PantallaHistorial extends StatelessWidget {
  const PantallaHistorial({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Historial de Pedidos",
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
              Text(
                "Pedidos Recientes",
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
                    _buildHistoryItem("15 Dic 2024", "Caramel Macchiato, Croissant", "\$7.00", "Completado"),
                    _buildHistoryItem("14 Dic 2024", "Cold Brew, Muffin", "\$6.25", "Completado"),
                    _buildHistoryItem("13 Dic 2024", "Flat White, Sándwich", "\$8.50", "Completado"),
                    _buildHistoryItem("12 Dic 2024", "Cappuccino, Galleta", "\$5.50", "Completado"),
                    _buildHistoryItem("11 Dic 2024", "Mocha, Pastel", "\$9.25", "Completado"),
                  ],
                ),
              ),

              // Estadísticas
              Card(
                color: Color(0xFFD7CCC8),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatItem("12", "Pedidos totales"),
                      _buildStatItem("\$85.50", "Total gastado"),
                      _buildStatItem("5", "Favoritos"),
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

  Widget _buildHistoryItem(String date, String items, String total, String status) {
    return Card(
      margin: EdgeInsets.only(bottom: 10),
      color: Color(0xFFD7CCC8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Color(0xFF8B4513),
          child: Icon(Icons.receipt, color: Colors.white),
        ),
        title: Text(
          date,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF5D4037),
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(items, style: TextStyle(color: Color(0xFF8D6E63))),
            SizedBox(height: 4),
            Chip(
              label: Text(status, style: TextStyle(color: Colors.white, fontSize: 12)),
              backgroundColor: Color(0xFFA0522D),
            ),
          ],
        ),
        trailing: Text(
          total,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF8B4513),
            fontSize: 16,
          ),
        ),
        onTap: () {},
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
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
            fontSize: 12,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}