import 'dart:async';

import 'package:flutter/material.dart';
import 'package:qr_scan/models/scan_models.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapaScreen extends StatefulWidget {
  const MapaScreen({Key? key}) : super(key: key);

  @override
  State<MapaScreen> createState() => _MapaScreenState();
}

class _MapaScreenState extends State<MapaScreen> {

  Completer<GoogleMapController> _controller = Completer();
  MapType mapType = MapType.normal;

  void _cambiarTipoMapa() {
    setState(() {
      mapType = mapType == MapType.normal ? MapType.hybrid : MapType.normal;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Scan_model scan = ModalRoute.of(context)!.settings.arguments as Scan_model;

    final CameraPosition _puntInicial = CameraPosition(
      target: scan.getLatLng(),
      zoom: 17,
      tilt: 50,
      );

    Set<Marker> marker = new Set<Marker>();
    marker.add(new Marker(
      markerId: MarkerId("id1"),
      position: scan.getLatLng(),
      ));
    return Scaffold(
      appBar: AppBar(
        title: Text('Mapa'),
        backgroundColor: Colors.blue,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: const Icon(Icons.location_on, color: Colors.indigo,),
          )
        ],
      ),
      body: GoogleMap(
        myLocationEnabled: true,
        myLocationButtonEnabled: false,
        initialCameraPosition: _puntInicial,
        mapType: mapType,
        markers: marker,
        onMapCreated: (GoogleMapController controller) {
          _controller.complete(controller);
        },
        ),
        floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.layers),
        onPressed: _cambiarTipoMapa,
      ),
    );
  }
}
