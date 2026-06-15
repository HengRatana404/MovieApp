import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../api_key.dart';
import 'person_detail_model.dart';
import 'person_model.dart';

class PersonService {
  final _baseUrl = 'https://api.themoviedb.org/3/person';

  Future<PersonModel> read() async {
    try {
      final url = '$_baseUrl/popular?api_key=$apiKey';
      http.Response res = await http.get(Uri.parse(url));
      if (res.statusCode == 200) {
        return compute(personModelFromJson, res.body);
      } else {
        throw Exception('Error status code: ${res.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: ${e.toString()}');
    }
  }

  Future<PersonDetailModel> get(String personId) async {
    try {
      final url = '$_baseUrl/$personId?api_key=$apiKey';
      http.Response res = await http.get(Uri.parse(url));
      if (res.statusCode == 200) {
        return compute(personDetailModelFromJson, res.body);
      } else {
        throw Exception('Error status code: ${res.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: ${e.toString()}');
    }
  }
}
