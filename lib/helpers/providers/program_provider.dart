import 'package:radioactiva_tx/models/program_model.dart';
import 'package:radioactiva_tx/services/programs_service.dart';

class ProgramProvider {

  ProgramsService programService = ProgramsService();

  Future<List<ProgramModel>> obtenerProgramas() async {
    try {
      final programsData = await programService.obtenerProgramas();
      return programsData.map((data) => ProgramModel.fromJson(data)).toList();
    } catch (e) {
      print("Error al obtener programas: $e");
      return [];
    }
  }
}