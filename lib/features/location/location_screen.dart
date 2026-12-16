import 'package:flutter_examples/widgets/future_content.dart';
import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';

class LocationUnavailableException implements Exception {
  const LocationUnavailableException(this.message);

  final String message;

  @override
  String toString() => message;
}

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  late Future<Position> _position = _determinePosition();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("User Location")),
      body: FutureContent<Position>(
        future: _position,
        onRetry: () => setState(() => _position = _determinePosition()),
        builder: _buildPosition,
      ),
    );
  }

  Widget _buildPosition(BuildContext context, Position position) {
    return ListView(
      children: [
        ListTile(
          title: const Text("Latitude"),
          subtitle: Text("${position.latitude}"),
        ),
        ListTile(
          title: const Text("Longitude"),
          subtitle: Text("${position.longitude}"),
        ),
        ListTile(
          title: const Text("Accuracy"),
          subtitle: Text("${position.accuracy.round()} m"),
        ),
      ],
    );
  }

  Future<Position> _determinePosition() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const LocationUnavailableException("Location services are off.");
    }
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw const LocationUnavailableException(
        "Location permission was not granted.",
      );
    }
    return Geolocator.getCurrentPosition();
  }
}
