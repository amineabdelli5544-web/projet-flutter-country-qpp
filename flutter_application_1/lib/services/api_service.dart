import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/country.dart';

class ApiService {
  static const String _baseUrl = 'https://www.apicountries.com/countries';

  // DH-02: HTTP call
  Future<List<Country>> getCountries() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Country.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load countries');
      }
    } catch (e) {
      // DH-03: Rethrow to handle in Provider
      throw Exception('Error fetching data: $e');
    }
  }
}