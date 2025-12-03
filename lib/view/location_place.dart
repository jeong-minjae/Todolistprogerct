import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart' as latlng;

class LocationPlace extends StatefulWidget {
  const LocationPlace({super.key});

  @override
  State<LocationPlace> createState() => _LocationPlaceState();
}

class _LocationPlaceState extends State<LocationPlace> {
  late Position currentPosition;


  var value = Get.arguments ?? "__";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("위치보기"),
      backgroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
      foregroundColor:Theme.of(context).colorScheme.primaryContainer,
      
      ),
      body: flutterMap(),
    );
  }

  flutterMap() {
    return FlutterMap(
      
      options: MapOptions(
        initialCenter: latlng.LatLng(value[0], value[1]),
        initialZoom: 18.0,
      ),
      children: [
        TileLayer(
          urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
          userAgentPackageName: "com.tj.gpsmapapp",
        ),
        MarkerLayer(
          markers: [
            Marker(
              width: 150,
              height: 80,
              point: latlng.LatLng(value[0], value[1]),
              child: Column(
                children: [
                  Text(value[2]),
                  Icon(Icons.pin_drop, size: 30, color: Colors.red),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
