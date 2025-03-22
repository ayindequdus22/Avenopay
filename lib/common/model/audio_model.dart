class AudioModel {
  final String audioArt;
  final String title;
  final String category;
  final AudioMetrics audioMetrics;

  AudioModel({required this.audioArt, required this.category, required this.title, required this.audioMetrics});
}

class AudioMetrics {
  final String likes;
  final String downloads;
  final String plays;

  AudioMetrics({required this.likes, required this.downloads, required this.plays});

}