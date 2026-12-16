List<T> parseJsonList<T>(
  dynamic list,
  T Function(Map<String, dynamic> json) fromJson,
) {
  return [
    for (final dynamic item in list as List<dynamic>)
      fromJson(item as Map<String, dynamic>),
  ];
}
