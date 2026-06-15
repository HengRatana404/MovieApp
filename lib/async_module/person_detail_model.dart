import 'dart:convert';

PersonDetailModel personDetailModelFromJson(String str) =>
    PersonDetailModel.fromJson(json.decode(str) as Map<String, dynamic>);

String personDetailModelToJson(PersonDetailModel data) =>
    json.encode(data.toJson());

class PersonDetailModel {
  bool adult;
  List<String> alsoKnownAs;
  String biography;
  String birthday;
  String deathday;
  int gender;
  String homepage;
  int id;
  String imdbId;
  String knownForDepartment;
  String name;
  String placeOfBirth;
  double popularity;
  String profilePath;

  PersonDetailModel({
    required this.adult,
    required this.alsoKnownAs,
    required this.biography,
    required this.birthday,
    required this.deathday,
    required this.gender,
    required this.homepage,
    required this.id,
    required this.imdbId,
    required this.knownForDepartment,
    required this.name,
    required this.placeOfBirth,
    required this.popularity,
    required this.profilePath,
  });

  factory PersonDetailModel.fromJson(Map<String, dynamic> json) =>
      PersonDetailModel(
        adult: json['adult'] as bool? ?? false,
        alsoKnownAs: List<String>.from(
          (json['also_known_as'] as List? ?? <dynamic>[]).map(
            (x) => x.toString(),
          ),
        ),
        biography: json['biography'] as String? ?? '',
        birthday: json['birthday'] as String? ?? '',
        deathday: json['deathday'] as String? ?? '',
        gender: json['gender'] as int? ?? 0,
        homepage: json['homepage'] as String? ?? '',
        id: json['id'] as int? ?? 0,
        imdbId: json['imdb_id'] as String? ?? '',
        knownForDepartment: json['known_for_department'] as String? ?? '',
        name: json['name'] as String? ?? '',
        placeOfBirth: json['place_of_birth'] as String? ?? '',
        popularity: (json['popularity'] as num?)?.toDouble() ?? 0,
        profilePath: json['profile_path'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
    'adult': adult,
    'also_known_as': List<dynamic>.from(alsoKnownAs.map((x) => x)),
    'biography': biography,
    'birthday': birthday,
    'deathday': deathday,
    'gender': gender,
    'homepage': homepage,
    'id': id,
    'imdb_id': imdbId,
    'known_for_department': knownForDepartment,
    'name': name,
    'place_of_birth': placeOfBirth,
    'popularity': popularity,
    'profile_path': profilePath,
  };
}
