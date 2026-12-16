import 'package:material_ui/material_ui.dart';

class NetworkPicture extends StatelessWidget {
  const NetworkPicture({
    required this.url,
    this.size,
    this.fit = BoxFit.cover,
    super.key,
  });

  final String url;
  final double? size;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      width: size,
      height: size,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => SizedBox(
        width: size,
        height: size,
        child: const Center(child: Icon(Icons.broken_image_outlined)),
      ),
    );
  }
}
