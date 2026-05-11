import 'package:flutter/material.dart';
import '../models/program_model.dart';


class ProgramCard extends StatelessWidget {
  final ProgramModel program;

  const ProgramCard({Key? key, required this.program}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 410,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(program.program_icon),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.2),
            BlendMode.darken
          ),
        ),
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26, 
            blurRadius: 10, 
            offset: Offset(0, 5)
          )
        ],
      ),
    );
  }
}