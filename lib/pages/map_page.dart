import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:kelurahan_randusari/services/supabase_service.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final SupabaseService db = SupabaseService();
  Set<Marker> markers = {};

  @override
  void initState() {
    super.initState();
    loadPendudukMarkers();
  }

  Future<void> loadPendudukMarkers() async {
    final data = await db.getPenduduk();
    setState(() {
      markers = data.map((item) {
        return Marker(
          markerId: MarkerId(item['id']),
          position: LatLng(item['lat'], item['lng']),
          infoWindow: InfoWindow(
            title: item['nama'],
            snippet: 'RT ${item['rt']} / RW ${item['rw']}',
          ),
        );
      }).toSet();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Peta Data Penduduk")),
      body: GoogleMap(
        initialCameraPosition: const CameraPosition(
          target: LatLng(-7.64, 112.90), // Koordinat Kelurahan Randusari
          zoom: 15,
        ),
        markers: markers,
      ),
    );
  }
}
