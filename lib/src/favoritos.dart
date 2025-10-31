import 'package:flutter/material.dart';
import 'package:menudraw/src/pantallaprincipal.dart';

class PantallaFavoritos extends StatelessWidget {
  const PantallaFavoritos({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Mis Favoritos",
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
                "Tus Bebidas Favoritas",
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
                    _buildFavoriteItem("Caramel Macchiato", "4.8", "\$4.50", Icons.favorite),
                    _buildFavoriteItem("Cold Brew", "4.6", "\$3.75", Icons.favorite),
                    _buildFavoriteItem("Flat White", "4.9", "\$4.25", Icons.favorite),
                    _buildFavoriteItem("Mocha Blanco", "4.7", "\$4.75", Icons.favorite),
                    _buildFavoriteItem("Cappuccino", "4.5", "\$4.00", Icons.favorite_border),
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

  Widget _buildFavoriteItem(String name, String rating, String price, IconData icon) {
    return Card(
      margin: EdgeInsets.only(bottom: 10),
      color: Color(0xFFD7CCC8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Color(0xFF8B4513),
          child: Icon(Icons.coffee, color: Colors.white),
        ),
        title: Text(
          name,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF5D4037),
          ),
        ),
        subtitle: Row(
          children: [
            Icon(Icons.star, color: Colors.amber, size: 16),
            Text(rating, style: TextStyle(color: Color(0xFF8D6E63))),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              price,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF8B4513),
              ),
            ),
            SizedBox(width: 10),
            Icon(icon, color: Color(0xFF8B4513)),
          ],
        ),
        onTap: () {},
      ),
    );
  }
}