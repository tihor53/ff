import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: MapUI()));

class MapUI extends StatefulWidget {
  const MapUI({super.key});

  @override
  State<MapUI> createState() => _MapUIState();
}

class _MapUIState extends State<MapUI> {
  final List<Offset> markers = [];

  void add(Offset p) {
    setState(
      () => markers.add(
        p,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Map')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return GestureDetector(
            onTapUp: (details) => add(details.localPosition),
            child: Stack(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFFB3E5FC), Color(0xFFC8E6C9)],
                    ),
                  ),
                ),
                ...markers.map(
                  (m) => Positioned(
                    left: m.dx - 16,
                    top: m.dy - 32,
                    child: const Icon(
                      Icons.location_pin,
                      color: Colors.red,
                      size: 32,
                    ),
                  ),
                ),
                Positioned(
                  left: 12,
                  right: 12,
                  bottom: 16,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.92),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Tap anywhere to drop pins (count: ${markers.length})',
                      textAlign: TextAlign.center,
                    ),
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
