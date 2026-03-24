import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'La Casita de Papel',
      home: const CatalogoPage(),
    );
  }
}

class CatalogoPage extends StatelessWidget {
  const CatalogoPage({super.key});

  // Lista de productos con su información
  final List<Map<String, dynamic>> productos = const [
    {'img': 'https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/a.png', 'titulo': 'Colores', 'sub': 'Lápices de colores.', 'estrellas': 3.0},
    {'img': 'https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/d.png', 'titulo': 'Reglas', 'sub': 'Juego Geométrico.', 'estrellas': 4.5},
    {'img': 'https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/de.png', 'titulo': 'Fichas', 'sub': 'Juego de Fichas.', 'estrellas': 2.5},
    {'img': 'https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/f.png', 'titulo': 'Pro-Acuarelas', 'sub': 'Set de acuarelas.', 'estrellas': 5.0},
    {'img': 'https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/e.png', 'titulo': 'Acuarelas', 'sub': 'Acuarelas sencillas.', 'estrellas': 4.0},
    {'img': 'https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/paper.png', 'titulo': 'Hojas', 'sub': 'Paquete de hojas.', 'estrellas': 3.5},
    {'img': 'https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/3p.png', 'titulo': 'Pinceles', 'sub': 'Set de pinceles.', 'estrellas': 3.0},
    {'img': 'https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/bd.png', 'titulo': 'Block', 'sub': 'Block de dibujo.', 'estrellas': 5.0},
    {'img': 'https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/borra.png', 'titulo': 'Borrador', 'sub': 'Borrador largo.', 'estrellas': 4.0},
    {'img': 'https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/clip.png', 'titulo': 'Clip', 'sub': 'Clip mariposa.', 'estrellas': 4.5},
    {'img': 'https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/cm.png', 'titulo': 'Cinta Métrica', 'sub': 'Cinta métrica stanley.', 'estrellas': 5.0},
    {'img': 'https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/e2.png', 'titulo': 'Estuche', 'sub': 'Estuche azul.', 'estrellas': 4.0},
    {'img': 'https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/flv.png', 'titulo': 'Foami', 'sub': 'Foami verde liso.', 'estrellas': 2.0},
    {'img': 'https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/sp.png', 'titulo': 'Plumas', 'sub': 'Plumas de 3 colores.', 'estrellas': 3.5},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('La Casita de Papel', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color.fromARGB(255, 255, 17, 0),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 columnas
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          mainAxisExtent: 200, // Altura fija para cada contenedor
        ),
        itemCount: productos.length,
        itemBuilder: (context, index) {
          final item = productos[index];
          return Container(
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 216, 98, 98), // Color rojizo del fondo
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Imagen centrada con padding top
                Padding(
                  padding: const EdgeInsets.only(top: 5.0),
                  child: Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: Image.network(item['img'], height: 100, width: 100, fit: BoxFit.cover),
                    ),
                  ),
                ),
                // Contenido de texto
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item['titulo'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black)),
                      Text(item['sub'], style: const TextStyle(color: Colors.black54, fontSize: 14)),
                      const SizedBox(height: 5),
                      // Fila de estrellas
                      Row(
                        children: List.generate(5, (i) {
                          double rating = item['estrellas'];
                          return Icon(
                            i < rating.floor() 
                                ? Icons.star 
                                : (i < rating ? Icons.star_half : Icons.star_border),
                            color: const Color.fromARGB(255, 14, 74, 163),
                            size: 20,
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}