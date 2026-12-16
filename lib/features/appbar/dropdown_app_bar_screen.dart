import 'package:material_ui/material_ui.dart';

class DropdownAppBarScreen extends StatefulWidget {
  const DropdownAppBarScreen({super.key});

  @override
  State<DropdownAppBarScreen> createState() => _DropdownAppBarScreenState();
}

class _DropdownAppBarScreenState extends State<DropdownAppBarScreen> {
  static const List<String> _sections = ["Men", "Women"];

  String _selected = _sections.first;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: _buildDropdown()),
      body: Center(child: Text("Items for $_selected")),
    );
  }

  Widget _buildDropdown() {
    return DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: _selected,
        items: [
          for (final String section in _sections)
            DropdownMenuItem(value: section, child: Text(section)),
        ],
        onChanged: (section) {
          if (section != null) setState(() => _selected = section);
        },
      ),
    );
  }
}
