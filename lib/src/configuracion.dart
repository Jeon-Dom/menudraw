import 'package:flutter/material.dart';
import 'package:menudraw/src/pantallaprincipal.dart';

class PantallaConfiguracion extends StatelessWidget {
  const PantallaConfiguracion({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Configuración",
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
                "Preferencias de la App",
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
                    _buildSettingSection("Notificaciones", [
                      _buildSettingSwitch("Notificaciones push", "Recibe notificaciones sobre ofertas", true),
                      _buildSettingSwitch("Recordatorios", "Recordatorios de pedidos", true),
                      _buildSettingSwitch("Newsletter", "Ofertas y novedades", false),
                    ]),
                    _buildSettingSection("Privacidad", [
                      _buildSettingSwitch("Compartir datos", "Compartir datos para mejoras", false),
                      _buildSettingSwitch("Ubicación", "Usar mi ubicación para tiendas cercanas", true),
                    ]),
                    _buildSettingSection("Preferencias", [
                      _buildSettingOption("Idioma", "Español", Icons.language),
                      _buildSettingOption("Tema", "Automático", Icons.brightness_medium),
                      _buildSettingOption("Moneda", "USD", Icons.attach_money),
                    ]),
                    _buildSettingSection("Cuenta", [
                      _buildSettingOption("Cambiar contraseña", "Actualiza tu contraseña", Icons.lock),
                      _buildSettingOption("Eliminar cuenta", "Eliminar permanentemente", Icons.delete),
                    ]),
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

  Widget _buildSettingSection(String title, List<Widget> children) {
    return Card(
      margin: EdgeInsets.only(bottom: 20),
      color: Color(0xFFD7CCC8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5D4037),
              ),
            ),
            SizedBox(height: 10),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildSettingSwitch(String title, String subtitle, bool value) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        title,
        style: TextStyle(
          color: Color(0xFF5D4037),
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          color: Color(0xFF8D6E63),
          fontSize: 12,
        ),
      ),
      trailing: Switch(
        value: value,
        onChanged: (bool newValue) {},
        activeColor: Color(0xFF8B4513),
      ),
    );
  }

  Widget _buildSettingOption(String title, String value, IconData icon) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Color(0xFF8B4513)),
      title: Text(
        title,
        style: TextStyle(
          color: Color(0xFF5D4037),
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: TextStyle(
              color: Color(0xFF8D6E63),
            ),
          ),
          Icon(Icons.arrow_forward_ios, size: 16, color: Color(0xFF8D6E63)),
        ],
      ),
      onTap: () {},
    );
  }
}