class ProgramModel {
  final String program_icon;
  final String program_name;

  ProgramModel({
    required this.program_icon,
    required this.program_name,
  });

  factory ProgramModel.fromJson(Map<String, dynamic> json) {
    return ProgramModel(
      program_icon: json['program_icon'] ?? '',
      program_name: json['program_name'] ?? '',
    );
  }
}