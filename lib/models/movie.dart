import '../components/classification.dart';

class Movie {
  Movie(
      {required this.name,
      required this.classification,
      required this.duration,
      required this.sinopse,
      required this.genre,
      required this.imageURI,
      required this.sessions});

  final String name;
  final Classification classification;
  final String duration;
  final String sinopse;
  final String genre;
  final String? imageURI;
  final List<String>? sessions;

  Movie.fromJson(Map<String, dynamic> json)
      : name = json['name'].toString(),
        classification = Classification.values.firstWhere(
          (element) => element.classification == json['classification'],
        ),
        duration = json['duration'].toString(),
        sinopse = json['sinopse'].toString(),
        genre = json['genre'].toString(),
        imageURI = json['imageURI'] as String?,
        sessions = (json['sessions'] as List?)
            ?.map((session) => session.toString())
            .toList();
}
