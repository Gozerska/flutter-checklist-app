// Importa el paquete para guardar datos localmente en el celular
import 'package:shared_preferences/shared_preferences.dart';

// Importa los widgets y herramientas visuales de Flutter
import 'package:flutter/material.dart';

// Función principal que inicia la aplicación
void main() {
  // Ejecuta la clase principal de la app
  runApp(const MyApp());
}

// Clase principal de la aplicación
class MyApp extends StatelessWidget {
  // Constructor de la clase
  const MyApp({super.key});

  // Método que construye la interfaz
  @override
  Widget build(BuildContext context) {

    // MaterialApp es la base visual de Flutter
    return MaterialApp(

      // Nombre de la aplicación
      title: 'Checklist App',

      // Tema visual general
      theme: ThemeData(

        // Genera una paleta de colores automática
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),

      // Pantalla principal de la app
      home: const HomePage(),

      // Oculta la etiqueta DEBUG
      debugShowCheckedModeBanner: false,
    );
  }
}

// Clase StatefulWidget porque la interfaz cambia dinámicamente
class HomePage extends StatefulWidget {

  // Constructor
  const HomePage({super.key});

  // Crea el estado mutable de la pantalla
  @override
  State<HomePage> createState() => _HomePageState();
}

// Clase donde vive toda la lógica y estado de la pantalla
class _HomePageState extends State<HomePage> {

  // Lista que guarda si cada tarea está marcada o no
  List<bool> checked = [
    false,
    false,
    false,
    false,
    false,
  ];

  // Se ejecuta una sola vez al abrir la pantalla
  @override
  void initState() {

    // Ejecuta primero la lógica original de Flutter
    super.initState();

    // Carga datos guardados anteriormente
    cargarDatos();
  }

  // Función para cargar datos guardados en el celular
  Future<void> cargarDatos() async {

    // Obtiene acceso al almacenamiento local
    final prefs = await SharedPreferences.getInstance();

    // Obtiene la fecha actual
    String hoy = DateTime.now().toString().substring(0, 10);

    // Lee la última fecha guardada
    String? ultimaFecha = prefs.getString('fecha');

    // Verifica si la fecha guardada es igual a hoy
    if (ultimaFecha == hoy) {

      // Carga el estado guardado de cada tarea
      checked[0] = prefs.getBool('item0') ?? false;
      checked[1] = prefs.getBool('item1') ?? false;
      checked[2] = prefs.getBool('item2') ?? false;
      checked[3] = prefs.getBool('item3') ?? false;
      checked[4] = prefs.getBool('item4') ?? false;

    } else {

      // Reinicia todas las tareas si cambió el día
      checked = [
        false,
        false,
        false,
        false,
        false,
      ];

      // Guarda cada tarea como desmarcada
      await prefs.setBool('item0', false);
      await prefs.setBool('item1', false);
      await prefs.setBool('item2', false);
      await prefs.setBool('item3', false);
      await prefs.setBool('item4', false);

      // Guarda la nueva fecha actual
      await prefs.setString('fecha', hoy);
    }

    // Actualiza visualmente la pantalla
    setState(() {});
  }

  // Construye toda la interfaz visual
  @override
  Widget build(BuildContext context) {

    // Estructura principal de pantalla
    return Scaffold(

      // Color de fondo general
      backgroundColor: const Color.fromARGB(255, 218, 218, 219),

      // Barra superior de la aplicación
      appBar: AppBar(

        // Color de la barra superior
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),

        // Texto del título
        title: const Text(

          // Texto visible
          "Actividades Diarias",

          // Estilo visual del texto
          style: TextStyle(

            // Color del texto
            color: Color.fromARGB(255, 255, 255, 255),

            // Texto en negrita
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // Contenido principal de la pantalla
      body: Padding(

        // Espaciado interno
        padding: const EdgeInsets.all(16),

        // Organiza widgets verticalmente
        child: Column(

          // Lista de widgets hijos
          children: [

            // Espacio vertical
            const SizedBox(height: 20),

            // Expande la lista para ocupar espacio disponible
            Expanded(

              // Lista desplazable
              child: ListView(

                // Elementos de la lista
                children: [

                  // Primer elemento de checklist
                  ListTile(

                    // Icono izquierdo interactivo
                    leading: IconButton(

                      // Icono dinámico
                      icon: Icon(

                        // Si está marcado muestra checkbox lleno
                        checked[0]
                            ? Icons.check_box

                            // Si no está marcado muestra vacío
                            : Icons.check_box_outline_blank,

                        // Color del icono
                        color: Colors.black,
                      ),

                      // Acción al presionar
                      onPressed: () async {

                        // Acceso al almacenamiento local
                        final prefs =
                            await SharedPreferences.getInstance();

                        // Actualiza interfaz
                        setState(() {

                          // Invierte el valor true/false
                          checked[0] = !checked[0];
                        });

                        // Guarda el nuevo valor
                        await prefs.setBool('item0', checked[0]);
                      },
                    ),

                    // Texto de la tarea
                    title: const Text('Vitaminas'),
                  ),

                  // Segunda tarea
                  ListTile(
                    leading: IconButton(
                      icon: Icon(
                        checked[1]
                            ? Icons.check_box
                            : Icons.check_box_outline_blank,
                        color: Colors.black,
                      ),
                      onPressed: () async {

                        // Acceso al almacenamiento local
                        final prefs =
                            await SharedPreferences.getInstance();

                        // Actualiza interfaz
                        setState(() {

                          // Cambia el estado de la tarea
                          checked[1] = !checked[1];
                        });

                        // Guarda el estado
                        await prefs.setBool('item1', checked[1]);
                      },
                    ),

                    // Nombre de la tarea
                    title: const Text('Creatina'),
                  ),

                  // Tercera tarea
                  ListTile(
                    leading: IconButton(
                      icon: Icon(
                        checked[2]
                            ? Icons.check_box
                            : Icons.check_box_outline_blank,
                        color: Colors.black,
                      ),
                      onPressed: () async {

                        // Acceso al almacenamiento
                        final prefs =
                            await SharedPreferences.getInstance();

                        // Refresca interfaz
                        setState(() {

                          // Cambia valor booleano
                          checked[2] = !checked[2];
                        });

                        // Guarda nuevo estado
                        await prefs.setBool('item2', checked[2]);
                      },
                    ),

                    // Texto visible
                    title: const Text('Gym'),
                  ),

                  // Cuarta tarea
                  ListTile(
                    leading: IconButton(
                      icon: Icon(
                        checked[3]
                            ? Icons.check_box
                            : Icons.check_box_outline_blank,
                        color: Colors.black,
                      ),
                      onPressed: () async {

                        // Acceso a SharedPreferences
                        final prefs =
                            await SharedPreferences.getInstance();

                        // Actualiza pantalla
                        setState(() {

                          // Cambia estado actual
                          checked[3] = !checked[3];
                        });

                        // Guarda el dato
                        await prefs.setBool('item3', checked[3]);
                      },
                    ),

                    // Nombre de tarea
                    title: const Text('Cardio'),
                  ),

                  // Quinta tarea
                  ListTile(
                    leading: IconButton(
                      icon: Icon(
                        checked[4]
                            ? Icons.check_box
                            : Icons.check_box_outline_blank,
                        color: Colors.black,
                      ),
                      onPressed: () async {

                        // Obtiene acceso al almacenamiento
                        final prefs =
                            await SharedPreferences.getInstance();

                        // Redibuja la interfaz
                        setState(() {

                          // Cambia true por false o viceversa
                          checked[4] = !checked[4];
                        });

                        // Guarda el nuevo estado
                        await prefs.setBool('item4', checked[4]);
                      },
                    ),

                    // Texto mostrado
                    title: const Text('Magnesio'),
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

