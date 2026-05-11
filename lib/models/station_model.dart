import 'dart:ui';
import 'package:radioactiva_tx/helpers/constants.dart';

class StationModel {
  final String name;
  final String acronimo;
  final String streamingUrl;
  final String imageUrl;
  final String slogan;
  final Color color;

  StationModel({
    required this.name,
    required this.acronimo,
    required this.streamingUrl,
    required this.imageUrl,
    required this.slogan,
    this.color = appYellow,
  });
}

// Datos
final List<StationModel> dummyEstaciones = [
  StationModel(
    name: "Radioactiva Tx",
    acronimo: "RTX",
    streamingUrl: "https://stream.freepi.io:8010/stream",
    imageUrl: "https://cloud.freepi.io/enterprise/Radioactiva_Tx/stations/image_2024-04-04_192330024.webp",
    slogan: "¡La Radio Alternativa!",
    color: appYellow,
  ),
  StationModel(
    name: "Live Jazz Radio",
    acronimo: "LJR",
    streamingUrl: "https://stream.freepi.io/8012/live",
    imageUrl: "https://cloud.freepi.io/enterprise/Radioactiva_Tx/stations/LIVEJAZZ_RADIO_-_CDMX.webp",
    slogan: "La síncopa de nuestras latitudes",
    color: const Color.fromARGB(255, 0, 110, 255),
  ),
];