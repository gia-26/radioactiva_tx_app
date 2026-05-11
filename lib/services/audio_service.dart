import 'dart:async';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import '../models/station_model.dart';

class MyAudioService {
  static final MyAudioService _instance = MyAudioService._internal();
  factory MyAudioService() => _instance;
  MyAudioService._internal();

  final AudioPlayer _player = AudioPlayer();

  //Controlador para la estación actual
  final _stationController = StreamController<StationModel?>.broadcast();
  Stream<StationModel?> get currentStationStream => _stationController.stream;
  StationModel? _currentStation;

  Stream<PlayerState> get playerStateStream => _player.playerStateStream;
  Stream<IcyMetadata?> get metadataStream => _player.icyMetadataStream;

  Future<void> playStream(StationModel station) async {
    await _player.stop(); 
    _currentStation = station;
    _stationController.add(station);

    try {

      print("Reproduciendo: ${station.name} - ${station.streamingUrl}");
      await _player.setAudioSource(
        AudioSource.uri(
          Uri.parse(station.streamingUrl),
          // Creación de la notificación
          tag: MediaItem(
            id: station.streamingUrl,
            album: "Radioactiva TX",
            title: station.name,
            artist: station.slogan,
            artUri: Uri.parse(station.imageUrl),
          ),
        ),
      );

      _player.play();
    } catch (e) {
      print("Error: $e");
    }
  }

  // Método get para obtener la estación actual
  StationModel? get currentStation => _currentStation;

  Future<void> pause() => _player.pause();
  Future<void> play() => _player.play();
  Future<void> previous() => _player.seekToPrevious();
  Future<void> next() => _player.seekToNext();
}