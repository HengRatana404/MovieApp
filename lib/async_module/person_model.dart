import 'dart:convert';

PersonModel personModelFromJson(String str) =>
    PersonModel.fromJson(json.decode(str) as Map<String, dynamic>);

String personModelToJson(PersonModel data) => json.encode(data.toJson());

class PersonModel {
  int page;
  List<PersonResult> results;
  int totalPages;
  int totalResults;

  PersonModel({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory PersonModel.fromJson(Map<String, dynamic> json) => PersonModel(
    page: json['page'] as int? ?? 0,
    results: List<PersonResult>.from(
      (json['results'] as List? ?? <dynamic>[]).map(
        (x) => PersonResult.fromJson((x as Map).cast<String, dynamic>()),
      ),
    ),
    totalPages: json['total_pages'] as int? ?? 0,
    totalResults: json['total_results'] as int? ?? 0,
  );

  Map<String, dynamic> toJson() => {
    'page': page,
    'results': List<dynamic>.from(results.map((x) => x.toJson())),
    'total_pages': totalPages,
    'total_results': totalResults,
  };
}

class PersonResult {
  bool adult;
  int gender;
  int id;
  String knownForDepartment;
  String name;
  String originalName;
  double popularity;
  String profilePath;

  PersonResult({
    required this.adult,
    required this.gender,
    required this.id,
    required this.knownForDepartment,
    required this.name,
    required this.originalName,
    required this.popularity,
    required this.profilePath,
  });

  factory PersonResult.fromJson(Map<String, dynamic> json) => PersonResult(
    adult: json['adult'] as bool? ?? false,
    gender: json['gender'] as int? ?? 0,
    id: json['id'] as int? ?? 0,
    knownForDepartment: json['known_for_department'] as String? ?? '',
    name: json['name'] as String? ?? '',
    originalName: json['original_name'] as String? ?? '',
    popularity: (json['popularity'] as num?)?.toDouble() ?? 0,
    profilePath: json['profile_path'] as String? ?? '',
  );

  Map<String, dynamic> toJson() => {
    'adult': adult,
    'gender': gender,
    'id': id,
    'known_for_department': knownForDepartment,
    'name': name,
    'original_name': originalName,
    'popularity': popularity,
    'profile_path': profilePath,
  };
}
