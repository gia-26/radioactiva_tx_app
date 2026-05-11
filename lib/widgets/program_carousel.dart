import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:radioactiva_tx/helpers/providers/program_provider.dart';
import 'package:radioactiva_tx/widgets/program_card.dart';
import '../models/program_model.dart';

class ProgramCarousel extends StatelessWidget {
  const ProgramCarousel({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final programsProvider = ProgramProvider();

    return FutureBuilder<List<ProgramModel>>(
      future: programsProvider.obtenerProgramas(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final programs = snapshot.data ?? [];

        return CarouselSlider.builder(
          itemCount: programs.length,
          itemBuilder: (context, index, realIndex) {
            final program = programs[index];
            return ProgramCard(program: program);
          },
          options: CarouselOptions(
            height: 410,
            enlargeCenterPage: true,
            autoPlay: true,
            aspectRatio: 16 / 9,
            viewportFraction: 0.98,
            enableInfiniteScroll: true,
          ),
        );
      },
    );
  }
}