import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/place_model.dart';

class PlaceService {
  static const String baseUrl = "http://10.0.2.2:8080/api/places";
  // ⚠ Android emulator dùng 10.0.2.2 thay cho localhost

  static Future<List<Place>> getAllPlace() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Place.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load places");
    }
  }
}
