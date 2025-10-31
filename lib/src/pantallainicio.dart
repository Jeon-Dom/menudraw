import 'package:flutter/material.dart';
import 'package:menudraw/src/pantallaprincipal.dart';

class PantallaInicio extends StatelessWidget {
  const PantallaInicio({Key? key}) : super(key: key);

  // Método para construir el banner promocional
  Widget _buildPromoBanner() {
    return Container(
      height: 150,
      decoration: BoxDecoration(
        color: Color(0xFF8B4513),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "¡Oferta Especial!",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 5),
            Text(
              "2x1 en todos los lattes",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Método para construir categorías
  Widget _buildCategoryCard(String name, Color color) {
    return Container(
      width: 120,
      margin: EdgeInsets.only(right: 15),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.coffee, color: Colors.white, size: 40),
          SizedBox(height: 8),
          Text(
            name,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // Método para construir items de producto
  Widget _buildProductItem(String name, String price, String rating) {
    return Card(
      margin: EdgeInsets.only(bottom: 15),
      color: Color(0xFFD7CCC8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Color(0xFF8B4513),
          radius: 25,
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
            Text(
              rating,
              style: TextStyle(color: Color(0xFF8D6E63)),
            ),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              price,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF5D4037),
                fontSize: 16,
              ),
            ),
          ],
        ),
        onTap: () {},
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Inicio - Coffee Shop",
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
            // Banner promocional
            _buildPromoBanner(),
            SizedBox(height: 20),

            // Categorías de café
            Text(
              "Categorías",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5D4037),
              ),
            ),
            SizedBox(height: 15),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildCategoryCard("Espresso", Color(0xFFA0522D)),
                  _buildCategoryCard("Cappuccino", Color(0xFF8B4513)),
                  _buildCategoryCard("Latte", Color(0xFFA0522D)),
                  _buildCategoryCard("Mocha", Color(0xFF8B4513)),
                ],
              ),
            ),
            SizedBox(height: 25),

            // Productos destacados
            Text(
              "Productos Destacados",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5D4037),
              ),
            ),
            SizedBox(height: 15),
            Column(
              children: [
                _buildProductItem("Caramel Macchiato", "\$4.50", "4.8"),
                _buildProductItem("Cold Brew", "\$3.75", "4.6"),
                _buildProductItem("Flat White", "\$4.25", "4.9"),
                _buildProductItem("Americano", "\$3.50", "4.5"),
                _buildProductItem("Mocha Blanco", "\$4.75", "4.7"),
              ],
            ),
            SizedBox(height: 20),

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