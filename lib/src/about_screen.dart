import 'package:flutter/material.dart';
import './navbar.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: NavBar(),
      appBar: AppBar(
        title: Text("Acerca de"),
        backgroundColor: const Color.fromARGB(255, 128, 98, 167),
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(255, 158, 102, 167),
              Colors.white,
            ],
            stops: [0.25, 0.25],
          ),
        ),
        child: Column(
          children: [
            // Header con logo e información
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.apps,
                      size: 50,
                      color: Color.fromARGB(255, 158, 68, 109),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Mi App",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "v1.0.0",
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),

            // Contenido principal
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // Información del desarrollador
                      _buildInfoSection(
                        Icons.person,
                        "Desarrollado por",
                        "Domenica Espinosa\nYavirac EDU",
                        Colors.blue,
                      ),
                      SizedBox(height: 15),

                      // Información de contacto
                      _buildInfoSection(
                        Icons.email,
                        "Contacto",
                        "ddi.espinosa@yavirac.edu.ec", // CORREGIDO: era "ddl.espinosa"
                        Colors.green,
                      ),
                      SizedBox(height: 15),

                      // Tecnologías utilizadas
                      _buildInfoSection(
                        Icons.code,
                        "Tecnologías",
                        "Flutter • Dart • Material Design", // CORREGIDO: formato mejorado
                        Colors.orange,
                      ),
                      SizedBox(height: 15),

                      // Última actualización
                      _buildInfoSection(
                        Icons.update,
                        "Última actualización",
                        "Noviembre 2024",
                        Colors.purple,
                      ),
                      SizedBox(height: 30),

                      // Mensaje final
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: Column(
                          children: [
                            Text(
                              "¡Gracias por usar nuestra aplicación!",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Colors.grey.shade700,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 10),
                            Text(
                              "Estamos comprometidos con brindarte la mejor experiencia.", // CORREGIDO: "brindarte" en lugar de "brillante"
                              style: TextStyle(
                                color: Colors.grey.shade600,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection(IconData icon, String title, String content, Color color) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: EdgeInsets.all(15),
        child: Row(
          children: [
            // Icono
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            SizedBox(width: 15),
            
            // Texto
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    content,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade800,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}