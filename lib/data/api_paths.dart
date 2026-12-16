abstract final class ApiPaths {
  static const String _jsonPlaceholderHost = "jsonplaceholder.typicode.com";

  static Uri photo(int id) => Uri.https(_jsonPlaceholderHost, "/photos/$id");

  static Uri photos({required int limit}) =>
      Uri.https(_jsonPlaceholderHost, "/photos", {"_limit": "$limit"});

  static Uri post(int id) => Uri.https(_jsonPlaceholderHost, "/posts/$id");

  static Uri posts({required int limit}) =>
      Uri.https(_jsonPlaceholderHost, "/posts", {"_limit": "$limit"});

  static final Uri randomUser = Uri.https("randomuser.me", "/api/");

  static final Uri kathmanduForecast = Uri.https(
    "api.open-meteo.com",
    "/v1/forecast",
    {
      "latitude": "27.7172",
      "longitude": "85.324",
      "hourly": "temperature_2m",
      "forecast_days": "1",
      "timezone": "auto",
    },
  );

  static String placeholderImage(String seed, {required int size}) =>
      "https://picsum.photos/seed/$seed/$size/$size";
}
