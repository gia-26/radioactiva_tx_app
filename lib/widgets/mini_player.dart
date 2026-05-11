import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:radioactiva_tx/helpers/constants.dart';
import 'package:radioactiva_tx/models/station_model.dart';
import 'package:radioactiva_tx/screens/player_screen.dart';
import 'package:radioactiva_tx/services/audio_service.dart';

class MiniPlayer extends StatelessWidget {
  final StationModel? initialStation;

  const MiniPlayer({Key? key, this.initialStation}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final audioService = MyAudioService();

    return StreamBuilder<StationModel?>(
      stream: audioService.currentStationStream,
      initialData:  initialStation ?? audioService.currentStation,
      builder: (context, stationSnapshot) {
        final station = stationSnapshot.data ?? initialStation;

        if (station == null) {
          return const SizedBox.shrink();
        }

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) => PlayerScreen(),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
        
                  const begin = Offset(0.0, 1.0); 
                  const end = Offset.zero;
                  const curve = Curves.easeOutQuint;
        
                  var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                  var offsetAnimation = animation.drive(tween);
        
                  return SlideTransition(
                    position: offsetAnimation,
                    child: child,
                  );
                },
                transitionDuration: const Duration(milliseconds: 800),
              ),
            );
          },
          child: Center(
            child: Container(
              width: 350,
              margin: const EdgeInsets.symmetric(horizontal: 10),
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 18),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [station.color, station.color.withOpacity(0.9), const Color.fromARGB(255, 0, 0, 0)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                color: station.color,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  Container(
                    height: 60,
                    width: 60,
                    child: CircleAvatar(
                      backgroundImage: NetworkImage(station.imageUrl),
                    ),
                  ),
                  const SizedBox(width: 15),
                  // Información de la pista
                  Expanded(
                    child: StreamBuilder<IcyMetadata?>(
                      stream: MyAudioService().metadataStream,
                      builder: (context, snapshot) {
                        final metadata = snapshot.data;
                        
                        String title = metadata?.info?.title ?? "Cargando estación...";
                        
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(station.name, 
                              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w300, color: station.color == appYellow ? Colors.black : Colors.white),),
                            Text(
                              title, 
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: station.color == appYellow ? Colors.black : Colors.white),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  StreamBuilder<PlayerState>(
                    stream: MyAudioService().playerStateStream,
                    builder: (context, snapshot) {
                      final playerState = snapshot.data;
                      final processingState = playerState?.processingState;
                      final playing = playerState?.playing;
        
                      if (processingState == ProcessingState.loading ||
                          processingState == ProcessingState.buffering) {
                        return SizedBox(
                          width: 24, height: 24,
                          child: CircularProgressIndicator(strokeWidth: 2, color: station.color),
                        );
                      }
        
                      if (playing == true) {
                        return IconButton(
                          icon: Icon(Icons.pause, color: station.color),
                          onPressed: () => MyAudioService().pause(),
                        );
                      }
        
                      return IconButton(
                        icon: Icon(Icons.play_arrow, color: station.color),
                        onPressed: () => MyAudioService().playStream(station),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      }
    );
  }
}