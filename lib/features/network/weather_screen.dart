import 'package:flutter_examples/data/example_api.dart';
import 'package:flutter_examples/models/hourly_temperature.dart';
import 'package:flutter_examples/widgets/future_content.dart';
import 'package:material_ui/material_ui.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  late Future<List<HourlyTemperature>> _forecast = fetchHourlyTemperatures();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Weather in Kathmandu")),
      body: FutureContent<List<HourlyTemperature>>(
        future: _forecast,
        onRetry: () => setState(() => _forecast = fetchHourlyTemperatures()),
        builder: _buildForecast,
      ),
    );
  }

  Widget _buildForecast(
    BuildContext context,
    List<HourlyTemperature> temperatures,
  ) {
    return ListView(
      children: [
        for (final HourlyTemperature temperature in temperatures)
          ListTile(
            leading: const Icon(Icons.thermostat),
            title: Text(temperature.timeLabel),
            trailing: Text("${temperature.celsius.toStringAsFixed(1)} °C"),
          ),
      ],
    );
  }
}
