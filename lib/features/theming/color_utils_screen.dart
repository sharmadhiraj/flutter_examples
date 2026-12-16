import 'package:flutter_examples/features/theming/color_conversions.dart';
import 'package:flutter_examples/widgets/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

class ColorUtilsScreen extends StatefulWidget {
  const ColorUtilsScreen({super.key});

  @override
  State<ColorUtilsScreen> createState() => _ColorUtilsScreenState();
}

class _ColorUtilsScreenState extends State<ColorUtilsScreen> {
  static const String _initialHex = "3F51B5";

  final TextEditingController _hexController = TextEditingController(
    text: _initialHex,
  );
  Color? _color = colorFromHex(_initialHex);

  @override
  void dispose() {
    _hexController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color? color = _color;
    return Scaffold(
      appBar: AppBar(title: const Text("Color Utils")),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          TextField(
            controller: _hexController,
            decoration: InputDecoration(
              labelText: "Hex code",
              prefixText: "#",
              errorText: color == null ? "Not a valid hex code" : null,
            ),
            onChanged: (value) => setState(() => _color = colorFromHex(value)),
          ),
          const SizedBox(height: AppSpacing.md),
          if (color != null) ..._buildPreview(color),
        ],
      ),
    );
  }

  List<Widget> _buildPreview(Color color) {
    final MaterialColor swatch = toMaterialColor(color);
    return [
      Container(height: 48, color: color),
      const SizedBox(height: AppSpacing.md),
      Wrap(
        spacing: AppSpacing.xs,
        runSpacing: AppSpacing.xs,
        children: [
          for (final int shade in swatchShades)
            Container(
              width: 48,
              height: 48,
              color: swatch[shade],
              alignment: Alignment.center,
              child: Text(
                "$shade",
                style: TextStyle(
                  fontSize: 10,
                  color:
                      ThemeData.estimateBrightnessForColor(swatch[shade]!) ==
                          Brightness.dark
                      ? Colors.white
                      : Colors.black,
                ),
              ),
            ),
        ],
      ),
      const SizedBox(height: AppSpacing.md),
      Theme(
        data: ThemeData(colorSchemeSeed: color),
        child: Builder(
          builder: (context) => FilledButton(
            onPressed: () {},
            child: const Text("Button themed from this color"),
          ),
        ),
      ),
    ];
  }
}
