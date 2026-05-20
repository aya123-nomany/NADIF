import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapViewScreen extends StatefulWidget {
  const MapViewScreen({super.key});

  @override
  State<MapViewScreen> createState() => _MapViewScreenState();
}

class _MapViewScreenState extends State<MapViewScreen> {
  final MapController _mapController = MapController();
  final LatLng _center = LatLng(33.5731, -7.5898); // Casablanca

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _center,
              initialZoom: 13.0,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.nadif_app',
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: LatLng(33.585, -7.60),
                    width: 40,
                    height: 40,
                    child: const Icon(Icons.location_on, color: Colors.orange, size: 40),
                  ),
                  Marker(
                    point: LatLng(33.565, -7.58),
                    width: 40,
                    height: 40,
                    child: const Icon(Icons.location_on, color: Color(0xFF1D9E75), size: 40),
                  ),
                  Marker(
                    point: LatLng(33.575, -7.62),
                    width: 40,
                    height: 40,
                    child: const Icon(Icons.location_on, color: Color(0xFF1D9E75), size: 40),
                  ),
                ],
              ),
            ],
          ),

          // Search Header
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20)],
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    icon: Icon(Icons.search, color: Color(0xFF1D9E75)),
                    hintText: 'Trouver un bac proche...',
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
          ),

          // Info Card at Bottom
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20)],
              ),
              child: Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(color: const Color(0xFFF0FDF4), borderRadius: BorderRadius.circular(15)),
                    child: const Icon(Icons.delete_outline, color: Color(0xFF1D9E75), size: 30),
                  ),
                  const SizedBox(width: 15),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Bac de tri #12', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                        Text('Ouvert • 40% rempli', style: TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1D9E75),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Y ALLER', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
