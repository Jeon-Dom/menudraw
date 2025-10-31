import 'package:flutter/material.dart';
import 'package:menudraw/src/pantallaprincipal.dart';
import 'package:menudraw/src/pantallainicio.dart';
import 'package:menudraw/src/perfil.dart';
import 'package:menudraw/src/siguiente.dart';
import 'package:menudraw/src/miorden.dart';
import 'package:menudraw/src/favoritos.dart';
import 'package:menudraw/src/historial.dart';
import 'package:menudraw/src/recompensas.dart';
import 'package:menudraw/src/configuracion.dart';
import 'package:menudraw/src/ayuda.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Color(0xFFEFEBE9),
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(
                "Doménica Espinosa",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              accountEmail: Text(
                "Nivel Gold - 128 pts",
                style: TextStyle(
                  color: Colors.white70,
                ),
              ),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Color(0xFFD7CCC8),
                child: ClipOval(
                  child: Image.asset(
                    "images/cafe.png",
                    fit: BoxFit.cover,
                    width: 60,
                    height: 60,
                  ),
                ),
              ),
              decoration: BoxDecoration(
                color: Color(0xFF8B4513),
              ),
            ),
            
            // Botón de Inicio Principal
            ListTile(
              leading: Icon(Icons.home, color: Color(0xFF8B4513)),
              title: Text("Inicio Principal"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => PantallaPrincipal()),
                  (route) => false,
                );
              },
            ),
            Divider(color: Color(0xFFBCAAA4)),
            
            // Navegación entre páginas
            ListTile(
              leading: Icon(Icons.coffee, color: Color(0xFF8B4513)),
              title: Text("Menú Café"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PantallaInicio()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.shopping_cart, color: Color(0xFFA0522D)),
              title: Text("Mi Orden"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PantallaMiOrden()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.favorite, color: Color(0xFF8B4513)),
              title: Text("Favoritos"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PantallaFavoritos()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.history, color: Color(0xFFA0522D)),
              title: Text("Historial"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PantallaHistorial()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.card_giftcard, color: Color(0xFF8B4513)),
              title: Text("Recompensas"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PantallaRecompensas()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.person, color: Color(0xFFA0522D)),
              title: Text("Mi Perfil"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PantallaPerfil()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.school, color: Color(0xFF8B4513)),
              title: Text("Tutoriales"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PantallaSiguiente()),
                );
              },
            ),
            Divider(color: Color(0xFFBCAAA4)),
            
            // Otras opciones - ACTUALIZADAS
            ListTile(
              leading: Icon(Icons.settings, color: Color(0xFFA0522D)),
              title: Text("Configuración"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PantallaConfiguracion()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.help, color: Color(0xFF8B4513)),
              title: Text("Ayuda"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PantallaAyuda()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.exit_to_app, color: Color(0xFFA0522D)),
              title: Text("Cerrar Sesión"),
              onTap: () {
                Navigator.pop(context);
                print("Sesión cerrada");
              },
            ),
          ],
        ),
      ),
    );
  }
}