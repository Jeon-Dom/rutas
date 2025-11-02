import 'package:flutter/material.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
  return Drawer(
    child: ListView(
      children: [
        UserAccountsDrawerHeader(
          accountName: Text("Domenica Espinosa"),
          accountEmail: Text("ddi.espinosa@yavirac.edu.ec"),
          currentAccountPicture: CircleAvatar(
            radius: 30, // Tamaño del círculo
            backgroundColor: Colors.white, // Color de fondo si no hay imagen
            backgroundImage: AssetImage("images/images.jpg"), // Imagen directa
          ),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 129, 42, 141),
            image: DecorationImage(
              image: AssetImage("images/pared.jpg"),
              fit: BoxFit.cover,
            ),
          ),
        ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text("Inicio"),
            onTap: () {
              Navigator.pop(context); // Cierra el drawer
              Navigator.pushReplacementNamed(context, '/home');
            },
          ),
          ListTile(
            leading: Icon(Icons.search),
            title: Text("Buscar"),
            onTap: () {
              Navigator.pop(context); // Cierra el drawer
              Navigator.pushNamed(context, '/search');
            },
          ),
          ListTile(
            leading: Icon(Icons.notifications),
            title: Text("Notificaciones"),
            onTap: () {
              Navigator.pop(context); // Cierra el drawer
              Navigator.pushNamed(context, '/notifications');
            },
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text("Configuración"),
            onTap: () {
              Navigator.pop(context); // Cierra el drawer
              Navigator.pushNamed(context, '/settings');
            },
          ),
          ListTile(
            leading: Icon(Icons.info),
            title: Text("Acerca de"),
            onTap: () {
              Navigator.pop(context); // Cierra el drawer
              Navigator.pushNamed(context, '/about');
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.exit_to_app),
            title: Text("Cerrar Sesión"),
            onTap: () {
              Navigator.pop(context); // Cierra el drawer
              // Aquí puedes agregar lógica para cerrar sesión
              print("Cerrar sesión");
            },
          ),
        ],
      ),
    );
  }
}