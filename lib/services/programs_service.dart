import 'package:http/http.dart' as http;
import 'dart:convert';

class ProgramsService {
  final String apiUrl = "https://broadcast.freepi.io/radio/Api/programs_stations/radioactiva tx/";

  Future<List<Map<String, dynamic>>> obtenerProgramas() async {
    try {
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          "Access-key": "2025-RadioByFreepi*6808!?",
        },
      );
      if (response.statusCode == 200) {
        return List<Map<String, dynamic>>.from(json.decode(response.body));
      } else {
        throw Exception("Falló al cargar los programas: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching programs: $e");
      return [];
    }
  }
}