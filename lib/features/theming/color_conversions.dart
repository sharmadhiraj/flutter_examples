import 'package:material_ui/material_ui.dart';

const List<int> swatchShades = [
  50,
  100,
  200,
  300,
  400,
  500,
  600,
  700,
  800,
  900,
];

Color? colorFromHex(String hexCode) {
  final int? value = int.tryParse(
    "FF${hexCode.replaceAll("#", "")}",
    radix: 16,
  );
  return value == null ? null : Color(value);
}

MaterialColor toMaterialColor(Color color) {
  return MaterialColor(color.toARGB32(), {
    for (final int shade in swatchShades) shade: _shadeOf(color, shade),
  });
}

Color _shadeOf(Color color, int shade) {
  final double balance = 0.5 - shade / 1000;
  return Color.lerp(
    color,
    balance < 0 ? Colors.black : Colors.white,
    balance.abs() * 2,
  )!;
}
