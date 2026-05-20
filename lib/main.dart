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
  List<bool> checked = [false, false, false, false, false, false, false, false, false];

  double progreso = 0.0;

  void calcularProgreso() {
    int completadas = 0;

    for (bool item in checked) {
      if (item == true) {
        completadas++;
      }
    }

    progreso = completadas / checked.length;
  }

  String hoy = "";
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
    final prefs = await SharedPreferences.getInstance();

    hoy = DateTime.now().toString().substring(0, 10);

    checked[0] = prefs.getBool('${hoy}_item0') ?? false;
    checked[1] = prefs.getBool('${hoy}_item1') ?? false;
    checked[2] = prefs.getBool('${hoy}_item2') ?? false;
    checked[3] = prefs.getBool('${hoy}_item3') ?? false;
    checked[4] = prefs.getBool('${hoy}_item4') ?? false;
    checked[5] = prefs.getBool('${hoy}_item5') ?? false;
    checked[6] = prefs.getBool('${hoy}_item6') ?? false;
    checked[7] = prefs.getBool('${hoy}_item7') ?? false;
    checked[8] = prefs.getBool('${hoy}_item8') ?? false;

    calcularProgreso();
    setState(() {});
  }

  // Construye toda la interfaz visual
  @override
  Widget build(BuildContext context) {
    // Estructura principal de pantalla

 // Variable que verifica si todas las tareas de Rewards están completas
  bool rewardsCompletado =
      checked[5] &&
      checked[6] &&
      checked[7] &&
      checked[8];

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
                        final prefs = await SharedPreferences.getInstance();

                        // Actualiza interfaz
                        setState(() {
                          // Invierte el valor true/false
                          checked[0] = !checked[0];
                          calcularProgreso();
                        });

                        // Guarda el nuevo valor
                        await prefs.setBool('${hoy}_item0', checked[0]);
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
                        final prefs = await SharedPreferences.getInstance();

                        // Actualiza interfaz
                        setState(() {
                          // Cambia el estado de la tarea
                          checked[1] = !checked[1];
                          calcularProgreso();
                        });

                        // Guarda el estado
                        await prefs.setBool('${hoy}_item1', checked[1]);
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
                        final prefs = await SharedPreferences.getInstance();

                        // Refresca interfaz
                        setState(() {
                          // Cambia valor booleano
                          checked[2] = !checked[2];
                          calcularProgreso();
                        });

                        // Guarda nuevo estado
                        await prefs.setBool('${hoy}_item2', checked[2]);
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
                        final prefs = await SharedPreferences.getInstance();

                        // Actualiza pantalla
                        setState(() {
                          // Cambia estado actual
                          checked[3] = !checked[3];
                          calcularProgreso();
                        });

                        // Guarda el dato
                        await prefs.setBool('${hoy}_item3', checked[3]);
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
                        final prefs = await SharedPreferences.getInstance();

                        // Redibuja la interfaz
                        setState(() {
                          // Cambia true por false o viceversa
                          checked[4] = !checked[4];
                          calcularProgreso();
                        });

                        // Guarda el nuevo estado
                        await prefs.setBool('${hoy}_item4', checked[4]);
                      },
                    ),

                    // Texto mostrado
                    title: const Text('Magnesio'),
                  ),
                  ExpansionTile(
  
  title: Row(
  children: [

    Icon(
      rewardsCompletado
          ? Icons.check_box
          : Icons.check_box_outline_blank,
      color: Colors.black,
    ),

    const SizedBox(width: 10),

    const Text(
      "Rewards",
      style: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 18,
      ),
    ),
  ],
),

  children: [

    ListTile(
      leading: IconButton(
        icon: Icon(
          checked[5]
              ? Icons.check_box
              : Icons.check_box_outline_blank,
          color: Colors.black,
        ),

        onPressed: () async {

          final prefs =
              await SharedPreferences.getInstance();

          setState(() {

            checked[5] = !checked[5];

            calcularProgreso();
          });

          await prefs.setBool(
            '${hoy}_item5',
            checked[5],
          );
        },
      ),

      title: const Text('Bing celular'),
    ),

    ListTile(
      leading: IconButton(
        icon: Icon(
          checked[6]
              ? Icons.check_box
              : Icons.check_box_outline_blank,
          color: Colors.black,
        ),

        onPressed: () async {

          final prefs =
              await SharedPreferences.getInstance();

          setState(() {

            checked[6] = !checked[6];

            calcularProgreso();
          });

          await prefs.setBool(
            '${hoy}_item6',
            checked[6],
          );
        },
      ),

      title: const Text('Bing tablet'),
    ),

    ListTile(
      leading: IconButton(
        icon: Icon(
          checked[7]
              ? Icons.check_box
              : Icons.check_box_outline_blank,
          color: Colors.black,
        ),

        onPressed: () async {

          final prefs =
              await SharedPreferences.getInstance();

          setState(() {

            checked[7] = !checked[7];

            calcularProgreso();
          });

          await prefs.setBool(
            '${hoy}_item7',
            checked[7],
          );
        },
      ),

      title: const Text('Rewards Xbox'),
    ),

    ListTile(
      leading: IconButton(
        icon: Icon(
          checked[8]
              ? Icons.check_box
              : Icons.check_box_outline_blank,
          color: Colors.black,
        ),

        onPressed: () async {

          final prefs =
              await SharedPreferences.getInstance();

          setState(() {

            checked[8] = !checked[8];

            calcularProgreso();
          });

          await prefs.setBool(
            '${hoy}_item8',
            checked[8],
          );
        },
      ),

      title: const Text('Rewards PC'),
    ),
  ],
),
                ],
              ),
            ),
               LinearProgressIndicator(
              value: progreso,
              minHeight: 20,
              backgroundColor: const Color.fromARGB(255, 182, 18, 18),
              valueColor: const AlwaysStoppedAnimation<Color>(Color.fromARGB(255, 0, 0, 0)),
            ),

            const SizedBox(height: 10),

            Text("${(progreso * 100).toInt()}% completado"),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HistorialPage(),
                  ),
                );
              },
              child: const Text("Ver historial semanal"),
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

class HistorialPage extends StatefulWidget {
  const HistorialPage({super.key});

  @override
  State<HistorialPage> createState() => _HistorialPageState();
}

class _HistorialPageState extends State<HistorialPage> {
  List<String> historial = [];

  @override
  void initState() {
    super.initState();
    cargarHistorial();
  }

  Future<void> cargarHistorial() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> dias = [];

    for (int i = 0; i < 7; i++) {
      DateTime fecha = DateTime.now().subtract(Duration(days: i));

      String dia = fecha.toString().substring(0, 10);

      String texto = dia;

      if (prefs.getBool('${dia}_item0') == true) {
        texto += '\n✔ Vitaminas';
      }

      if (prefs.getBool('${dia}_item1') == true) {
        texto += '\n✔ Creatina';
      }

      if (prefs.getBool('${dia}_item2') == true) {
        texto += '\n✔ Gym';
      }

      if (prefs.getBool('${dia}_item3') == true) {
        texto += '\n✔ Cardio';
      }

      if (prefs.getBool('${dia}_item4') == true) {
        texto += '\n✔ Magnesio';
      }
      if (prefs.getBool('${dia}_item5') == true) {
        texto += '\n✔ Bing Celular';
      }
      if (prefs.getBool('${dia}_item6') == true) {
        texto += '\n✔ Bing Tablet';
      }
      if (prefs.getBool('${dia}_item7') == true) {
        texto += '\n✔ Rewards Xbox';
      }
      if (prefs.getBool('${dia}_item8') == true) {
        texto += '\n✔ Rewards PC';
      }

      dias.add(texto);
    }

    setState(() {
      historial = dias;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Historial semanal")),

      body: ListView.builder(
        itemCount: historial.length,

        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),

            child: Padding(
              padding: const EdgeInsets.all(16),

              child: Text(
                historial[index],
                style: const TextStyle(fontSize: 18),
              ),
            ),
          );
        },
      ),

      
    );
  }
}
