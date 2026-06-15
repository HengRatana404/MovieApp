import 'dart:convert';

TheMovieModel theMovieModelFromJson(String str) =>
    TheMovieModel.fromJson(json.decode(str) as Map<String, dynamic>);

String theMovieModelToJson(TheMovieModel data) => json.encode(data.toJson());

class TheMovieModel {
  Dates dates;
  int page;
  List<Result> results;
  int totalPages;
  int totalResults;

  TheMovieModel({
    required this.dates,
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory TheMovieModel.fromJson(Map<String, dynamic> json) => TheMovieModel(
    dates: Dates.fromJson(
      (json['dates'] as Map?)?.cast<String, dynamic>() ?? <String, dynamic>{},
    ),
    page: json['page'] as int? ?? 0,
    results: List<Result>.from(
      (json['results'] as List? ?? <dynamic>[]).map(
        (x) => Result.fromJson((x as Map).cast<String, dynamic>()),
      ),
    ),
    totalPages: json['total_pages'] as int? ?? 0,
    totalResults: json['total_results'] as int? ?? 0,
  );

  Map<String, dynamic> toJson() => {
    'dates': dates.toJson(),
    'page': page,
    'results': List<dynamic>.from(results.map((x) => x.toJson())),
    'total_pages': totalPages,
    'total_results': totalResults,
  };
}

class Dates {
  String maximum;
  String minimum;

  Dates({required this.maximum, required this.minimum});

  factory Dates.fromJson(Map<String, dynamic> json) => Dates(
    maximum: json['maximum'] as String? ?? '',
    minimum: json['minimum'] as String? ?? '',
  );

  Map<String, dynamic> toJson() => {
    'maximum': maximum,
    'minimum': minimum,
  };
}

class Result {
  bool adult;
  String backdropPath;
  List<int> genreIds;
  int id;
  String originalLanguage;
  String originalTitle;
  String overview;
  double popularity;
  String posterPath;
  String releaseDate;
  String title;
  bool video;
  double voteAverage;
  int voteCount;

  Result({
    required this.adult,
    required this.backdropPath,
    required this.genreIds,
    required this.id,
    required this.originalLanguage,
    required this.originalTitle,
    required this.overview,
    required this.popularity,
    required this.posterPath,
    required this.releaseDate,
    required this.title,
    required this.video,
    required this.voteAverage,
    required this.voteCount,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    adult: json['adult'] as bool? ?? false,
    backdropPath: json['backdrop_path'] as String? ?? '',
    genreIds: List<int>.from(
      (json['genre_ids'] as List? ?? <dynamic>[]).map((x) => x as int),
    ),
    id: json['id'] as int? ?? 0,
    originalLanguage: json['original_language'] as String? ?? '',
    originalTitle: json['original_title'] as String? ?? '',
    overview: json['overview'] as String? ?? '',
    popularity: (json['popularity'] as num?)?.toDouble() ?? 0,
    posterPath: json['poster_path'] as String? ?? '',
    releaseDate: json['release_date'] as String? ?? '',
    title: json['title'] as String? ?? '',
    video: json['video'] as bool? ?? false,
    voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0,
    voteCount: json['vote_count'] as int? ?? 0,
  );

  Map<String, dynamic> toJson() => {
    'adult': adult,
    'backdrop_path': backdropPath,
    'genre_ids': List<dynamic>.from(genreIds.map((x) => x)),
    'id': id,
    'original_language': originalLanguage,
    'original_title': originalTitle,
    'overview': overview,
    'popularity': popularity,
    'poster_path': posterPath,
    'release_date': releaseDate,
    'title': title,
    'video': video,
    'vote_average': voteAverage,
    'vote_count': voteCount,
  };
}
