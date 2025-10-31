import 'package:flutter/material.dart';
import 'package:menudraw/src/pantallaprincipal.dart';

class PantallaMiOrden extends StatelessWidget {
  const PantallaMiOrden({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Mi Orden Actual",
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
              // Resumen de orden
              Card(
                color: Color(0xFFD7CCC8),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Orden #001",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF5D4037),
                            ),
                          ),
                          Chip(
                            label: Text(
                              "Preparando",
                              style: TextStyle(color: Colors.white),
                            ),
                            backgroundColor: Color(0xFF8B4513),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Tiempo estimado: 5-10 min",
                        style: TextStyle(
                          color: Color(0xFF8D6E63),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),

              // Items de la orden
              Text(
                "Tu Pedido",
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
                    _buildOrderItem("Caramel Macchiato", "Grande", "\$4.50", 1),
                    _buildOrderItem("Croissant", "Regular", "\$2.50", 1),
                    _buildOrderItem("Agua Mineral", "500ml", "\$1.50", 1),
                  ],
                ),
              ),

              // Total y acciones
              Card(
                color: Color(0xFFD7CCC8),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Total:",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF5D4037),
                            ),
                          ),
                          Text(
                            "\$8.50",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF8B4513),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF8B4513),
                                padding: EdgeInsets.symmetric(vertical: 12),
                              ),
                              child: Text("Modificar Orden"),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFFA0522D),
                                padding: EdgeInsets.symmetric(vertical: 12),
                              ),
                              child: Text("Pagar"),
                            ),
                          ),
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

  Widget _buildOrderItem(String name, String size, String price, int quantity) {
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
        subtitle: Text(
          "Tamaño: $size • Cantidad: $quantity",
          style: TextStyle(color: Color(0xFF8D6E63)),
        ),
        trailing: Text(
          price,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF8B4513),
          ),
        ),
      ),
    );
  }
}