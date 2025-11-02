import 'package:flutter/material.dart';
import './navbar.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;
  bool _darkMode = false;
  bool _autoSync = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: NavBar(),
      appBar: AppBar(
        title: Text("Configuración"),
        backgroundColor: const Color.fromARGB(255, 216, 158, 225),
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(255, 96, 171, 175),
              Colors.white,
            ],
            stops: [0.15, 0.15],
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(20),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.settings, color: Colors.white, size: 24),
                  ),
                  SizedBox(width: 15),
                  Text(
                    "Ajustes de la App",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: ListView(
                  padding: EdgeInsets.all(20),
                  children: [
                    _buildSectionTitle("Preferencias"),
                    _buildSettingSwitch(
                      "Notificaciones",
                      "Recibir notificaciones push",
                      Icons.notifications,
                      _notifications,
                      (value) => setState(() => _notifications = value),
                    ),
                    _buildSettingSwitch(
                      "Modo Oscuro",
                      "Activar tema oscuro",
                      Icons.dark_mode,
                      _darkMode,
                      (value) => setState(() => _darkMode = value),
                    ),
                    _buildSettingSwitch(
                      "Sincronización automática",
                      "Sincronizar datos en segundo plano",
                      Icons.sync,
                      _autoSync,
                      (value) => setState(() => _autoSync = value),
                    ),
                    SizedBox(height: 20),
                    _buildSectionTitle("Cuenta"),
                    _buildSettingItem(
                      "Perfil",
                      "Editar información personal",
                      Icons.person,
                      () {},
                    ),
                    _buildSettingItem(
                      "Privacidad",
                      "Configurar privacidad y seguridad",
                      Icons.security,
                      () {},
                    ),
                    _buildSettingItem(
                      "Idioma",
                      "Español - Latinoamérica",
                      Icons.language,
                      () {},
                    ),
                    SizedBox(height: 20),
                    _buildSectionTitle("Soporte"),
                    _buildSettingItem(
                      "Ayuda y Soporte",
                      "Centro de ayuda y contacto",
                      Icons.help,
                      () {},
                    ),
                    _buildSettingItem(
                      "Términos y Condiciones",
                      "Políticas de uso",
                      Icons.description,
                      () {},
                    ),
                    _buildSettingItem(
                      "Versión",
                      "v1.0.0",
                      Icons.info,
                      () {},
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.grey.shade700,
        ),
      ),
    );
  }

  Widget _buildSettingSwitch(String title, String subtitle, IconData icon, bool value, Function(bool) onChanged) {
    return Card(
      margin: EdgeInsets.only(bottom: 10),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.purple.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.purple),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: Switch(
          value: value,
          onChanged: onChanged,
          activeColor: Colors.purple,
        ),
      ),
    );
  }

  Widget _buildSettingItem(String title, String subtitle, IconData icon, VoidCallback onTap) {
    return Card(
      margin: EdgeInsets.only(bottom: 10),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.purple.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.purple),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}