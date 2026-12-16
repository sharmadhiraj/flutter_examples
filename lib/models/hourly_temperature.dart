class HourlyTemperature {
  const HourlyTemperature({required this.time, required this.celsius});

  final DateTime time;
  final double celsius;

  String get timeLabel =>
      "${time.hour.toString().padLeft(2, "0")}:${time.minute.toString().padLeft(2, "0")}";

  static List<HourlyTemperature> parseList(dynamic body) {
    final Map<String, dynamic> hourly =
        (body as Map<String, dynamic>)["hourly"] as Map<String, dynamic>;
    final List<dynamic> times = hourly["time"] as List<dynamic>;
    final List<dynamic> temperatures =
        hourly["temperature_2m"] as List<dynamic>;
    return [
      for (int i = 0; i < times.length; i++)
        HourlyTemperature(
          time: DateTime.parse(times[i] as String),
          celsius: (temperatures[i] as num).toDouble(),
        ),
    ];
  }
}
