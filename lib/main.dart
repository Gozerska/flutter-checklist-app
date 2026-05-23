// ======================================
// IMPORTACIONES
// ======================================

// Guarda datos localmente
import 'package:shared_preferences/shared_preferences.dart';

// Widgets y herramientas visuales de Flutter
import 'package:flutter/material.dart';

import 'package:percent_indicator/circular_percent_indicator.dart';

// ======================================
// FUNCIÓN PRINCIPAL
// ======================================

void main() {
  runApp(const MyApp());
}

// ======================================
// APLICACIÓN PRINCIPAL
// ======================================

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Checklist App',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),

      home: const HomePage(),

      debugShowCheckedModeBanner: false,
    );
  }
}

// ======================================
// PANTALLA PRINCIPAL
// ======================================

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

// ======================================
// ESTADO Y LÓGICA PRINCIPAL
// ======================================

class _HomePageState extends State<HomePage> {
  // ======================================
  // VARIABLES DEL CHECKLIST
  // ======================================

  List<bool> checked = [
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
  ];

  // ======================================
  // VARIABLES DE CALORÍAS
  // ======================================

  List<Map<String, dynamic>> comidas = [];

  int totalCalorias = 0;

  int metaCalorias = 1800;

  // ======================================
  // VARIABLES GENERALES
  // ======================================

  double progreso = 0.0;

  String hoy = "";

  // ======================================
  // FUNCIONES DE PROGRESO
  // ======================================

  void calcularProgreso() {
    int completadas = 0;

    for (bool item in checked) {
      if (item == true) {
        completadas++;
      }
    }

    progreso = completadas / checked.length;
  }

  // ======================================
  // FUNCIONES DE CALORÍAS
  // ======================================

  void calcularCalorias() {
    totalCalorias = 0;

    for (var comida in comidas) {
      totalCalorias += comida["calorias"] as int;
    }
  }

  // ======================================
  // CICLO DE VIDA
  // ======================================

  @override
  void initState() {
    super.initState();

    cargarDatos();
  }

  // ======================================
  // CARGA DE DATOS
  // ======================================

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

    // =========================
// CARGAR COMIDAS DEL DÍA
// =========================

List<String> comidasGuardadas =
    prefs.getStringList('${hoy}_comidas') ?? [];

// Limpia la lista actual
comidas.clear();

// Recorre comidas guardadas
for (String item in comidasGuardadas) {

  List<String> partes = item.split('|');

  comidas.add({
    "nombre": partes[0],
    "calorias": int.parse(partes[1]),
  });
}

// Recalcula calorías
calcularCalorias();

    calcularProgreso();

    setState(() {});
  }

  // ======================================
  // VENTANA PARA AGREGAR COMIDA
  // ======================================

  void mostrarDialogoComida() {
    TextEditingController nombreController = TextEditingController();

    TextEditingController caloriasController = TextEditingController();

    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          title: const Text("Agregar comida"),

          content: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              TextField(
                controller: nombreController,

                decoration: const InputDecoration(labelText: "Comida"),
              ),

              TextField(
                controller: caloriasController,

                keyboardType: TextInputType.number,

                decoration: const InputDecoration(labelText: "Calorías"),
              ),
            ],
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text("Cancelar"),
            ),

            // Botón guardar
ElevatedButton(
  onPressed: () async {

    // Acceso al almacenamiento local
    final prefs = await SharedPreferences.getInstance();

    setState(() {

      // Agrega comida a la lista
      comidas.add({
        "nombre": nombreController.text,
        "calorias": int.parse(caloriasController.text),
      });

      // Recalcula calorías
      calcularCalorias();
    });

    // Guarda comidas del día
    await prefs.setStringList(
      '${hoy}_comidas',
      comidas.map((comida) {
        return '${comida["nombre"]}|${comida["calorias"]}';
      }).toList(),
    );

    // Cierra ventana
    Navigator.pop(context);
  },

  child: const Text("Guardar"),
),
          ],
        );
      },
    );
  }

  // ======================================
  // INTERFAZ PRINCIPAL
  // ======================================

  @override
  Widget build(BuildContext context) {
    bool rewardsCompletado =
        checked[5] && checked[6] && checked[7] && checked[8];

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 218, 218, 219),

      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),

        title: const Text(
          "Actividades Diarias",

          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: SingleChildScrollView(
  child: Column(
          children: [
            const SizedBox(height: 20),

            SizedBox(
  height: 380,

  child: Row(
    crossAxisAlignment: CrossAxisAlignment.start,

    children: [

      // ======================================
      // CHECKLIST
      // ======================================

      Expanded(
        flex: 2,

        child: Card(
          elevation: 4,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          child: Padding(
            padding: const EdgeInsets.all(10),

            child: ListView(
              children: [

                ListTile(
  contentPadding: EdgeInsets.zero,

  dense: true,
  visualDensity: VisualDensity.compact,
  horizontalTitleGap: 2,
  minLeadingWidth: 0,

  leading: IconButton(
    padding: EdgeInsets.zero,
    constraints: const BoxConstraints(),

    iconSize: 20,

    icon: Icon(
      checked[0]
          ? Icons.check_box
          : Icons.check_box_outline_blank,
    ),

    onPressed: () async {
      final prefs =
          await SharedPreferences.getInstance();

      setState(() {
        checked[0] = !checked[0];
        calcularProgreso();
      });

      await prefs.setBool(
        '${hoy}_item0',
        checked[0],
      );
    },
  ),

  title: const Text(
    'Vitaminas',
    style: TextStyle(fontSize: 13),
  ),
),

                ListTile(
  contentPadding: EdgeInsets.zero,

  dense: true,
  visualDensity: VisualDensity.compact,
  horizontalTitleGap: 2,
  minLeadingWidth: 0,

  leading: IconButton(
    padding: EdgeInsets.zero,
    constraints: const BoxConstraints(),

    iconSize: 20,

    icon: Icon(
      checked[1]
          ? Icons.check_box
          : Icons.check_box_outline_blank,
    ),

    onPressed: () async {
      final prefs =
          await SharedPreferences.getInstance();

      setState(() {
        checked[1] = !checked[1];
        calcularProgreso();
      });

      await prefs.setBool(
        '${hoy}_item1',
        checked[1],
      );
    },
  ),

  title: const Text(
    'Creatina',
    style: TextStyle(fontSize: 13),
  ),
),

                ListTile(
  contentPadding: EdgeInsets.zero,

  dense: true,
  visualDensity: VisualDensity.compact,
  horizontalTitleGap: 2,
  minLeadingWidth: 0,

  leading: IconButton(
    padding: EdgeInsets.zero,
    constraints: const BoxConstraints(),

    iconSize: 20,

    icon: Icon(
      checked[2]
          ? Icons.check_box
          : Icons.check_box_outline_blank,
    ),

    onPressed: () async {
      final prefs =
          await SharedPreferences.getInstance();

      setState(() {
        checked[2] = !checked[2];
        calcularProgreso();
      });

      await prefs.setBool(
        '${hoy}_item2',
        checked[2],
      );
    },
  ),

  title: const Text(
    'Gym',
    style: TextStyle(fontSize: 13),
  ),
),

                ListTile(
  contentPadding: EdgeInsets.zero,

  dense: true,
  visualDensity: VisualDensity.compact,
  horizontalTitleGap: 2,
  minLeadingWidth: 0,

  leading: IconButton(
    padding: EdgeInsets.zero,
    constraints: const BoxConstraints(),

    iconSize: 20,

    icon: Icon(
      checked[3]
          ? Icons.check_box
          : Icons.check_box_outline_blank,
    ),

    onPressed: () async {
      final prefs =
          await SharedPreferences.getInstance();

      setState(() {
        checked[3] = !checked[3];
        calcularProgreso();
      });

      await prefs.setBool(
        '${hoy}_item3',
        checked[3],
      );
    },
  ),

  title: const Text(
    'Cardio',
    style: TextStyle(fontSize: 13),
  ),
),

                ListTile(
  contentPadding: EdgeInsets.zero,

  dense: true,
  visualDensity: VisualDensity.compact,
  horizontalTitleGap: 2,
  minLeadingWidth: 0,

  leading: IconButton(
    padding: EdgeInsets.zero,
    constraints: const BoxConstraints(),

    iconSize: 20,

    icon: Icon(
      checked[4]
          ? Icons.check_box
          : Icons.check_box_outline_blank,
    ),

    onPressed: () async {
      final prefs =
          await SharedPreferences.getInstance();

      setState(() {
        checked[4] = !checked[4];
        calcularProgreso();
      });

      await prefs.setBool(
        '${hoy}_item4',
        checked[4],
      );
    },
  ),

  title: const Text(
    'Magnesio',
    style: TextStyle(fontSize: 13),
  ),
),

                ExpansionTile(
                  title: const Text(
                    "Rewards",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  children: [

                    ListTile(
  contentPadding: EdgeInsets.zero,

  dense: true,
  visualDensity: VisualDensity.compact,
  horizontalTitleGap: 2,
  minLeadingWidth: 0,

  leading: IconButton(
    padding: EdgeInsets.zero,
    constraints: const BoxConstraints(),

    iconSize: 20,

    icon: Icon(
      checked[5]
          ? Icons.check_box
          : Icons.check_box_outline_blank,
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

  title: const Text(
    'Bing celular',
    style: TextStyle(fontSize: 13),
  ),
),

                    ListTile(
  contentPadding: EdgeInsets.zero,

  dense: true,
  visualDensity: VisualDensity.compact,
  horizontalTitleGap: 2,
  minLeadingWidth: 0,

  leading: IconButton(
    padding: EdgeInsets.zero,
    constraints: const BoxConstraints(),

    iconSize: 20,

    icon: Icon(
      checked[6]
          ? Icons.check_box
          : Icons.check_box_outline_blank,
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

  title: const Text(
    'Bing tablet',
    style: TextStyle(fontSize: 13),
  ),
),
                    ListTile(
  contentPadding: EdgeInsets.zero,

  dense: true,
  visualDensity: VisualDensity.compact,
  horizontalTitleGap: 2,
  minLeadingWidth: 0,

  leading: IconButton(
    padding: EdgeInsets.zero,
    constraints: const BoxConstraints(),

    iconSize: 20,

    icon: Icon(
      checked[7]
          ? Icons.check_box
          : Icons.check_box_outline_blank,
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

  title: const Text(
    'Rewards Xbox',
    style: TextStyle(fontSize: 13),
  ),
),

                    ListTile(
  contentPadding: EdgeInsets.zero,

  dense: true,
  visualDensity: VisualDensity.compact,
  horizontalTitleGap: 2,
  minLeadingWidth: 0,

  leading: IconButton(
    padding: EdgeInsets.zero,
    constraints: const BoxConstraints(),

    iconSize: 20,

    icon: Icon(
      checked[8]
          ? Icons.check_box
          : Icons.check_box_outline_blank,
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

  title: const Text(
    'Rewards PC',
    style: TextStyle(fontSize: 13),
  ),
),
                  ],
                ),
              ],
            ),
          ),
        
        ),
      ),

      const SizedBox(width: 10),

      // ======================================
      // CÍRCULO DE PROGRESO
      // ======================================

      Expanded(
        flex: 2,

        child: Card(
          elevation: 4,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [

                const Text(
                  "Progreso diario",

                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                CircularPercentIndicator(
                  radius: 55,

                  lineWidth: 10,

                  percent: progreso,

                  animation: true,

                  circularStrokeCap:
                      CircularStrokeCap.round,

                  progressColor: Colors.black,

                  backgroundColor:
                      Colors.grey.shade300,

                  center: Text(
                    "${(progreso * 100).toInt()}%",

                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  "${(progreso * checked.length).toInt()} / ${checked.length}",

                  textAlign: TextAlign.center,

                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        ),
      ),
    ],
  ),
),


            // ======================================
            // APARTADO DE CALORÍAS
            // ======================================
            const SizedBox(height: 20),

            const Text(
              "Registro de calorías",

              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                mostrarDialogoComida();
              },

              child: const Text("Agregar comida"),
            ),

            const SizedBox(height: 10),

            Column(
              children: comidas.map((comida) {
                return ListTile(
                  leading: const Icon(Icons.restaurant),

                  title: Text(comida["nombre"]),

                  trailing: Text("${comida["calorias"]} kcal"),
                );
              }).toList(),
            ),

            const SizedBox(height: 10),

            Text(
              "Total: $totalCalorias kcal",

              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),

            Text(
              "Restantes: ${metaCalorias - totalCalorias} kcal",

              style: const TextStyle(fontSize: 16),
            ),

            // ======================================
            // HISTORIAL SEMANAL
            // ======================================
            const SizedBox(height: 10),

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
      ),
    );
  }
}

// ======================================
// PANTALLA DE HISTORIAL
// ======================================

class HistorialPage extends StatefulWidget {
  const HistorialPage({super.key});

  @override
  State<HistorialPage> createState() => _HistorialPageState();
}

// ======================================
// ESTADO DEL HISTORIAL
// ======================================

class _HistorialPageState extends State<HistorialPage> {
  List<String> historial = [];

  @override
  void initState() {
    super.initState();

    cargarHistorial();
  }

  // ======================================
  // CARGAR HISTORIAL
  // ======================================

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
      // =========================
// CALORÍAS DEL DÍA
// =========================

List<String> comidasDia =
    prefs.getStringList('${dia}_comidas') ?? [];

int totalDia = 0;

// Suma calorías
for (String item in comidasDia) {

  List<String> partes = item.split('|');

  totalDia += int.parse(partes[1]);
}

// Agrega calorías al historial
texto += '\n\n🔥 $totalDia / 1800 kcal';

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
