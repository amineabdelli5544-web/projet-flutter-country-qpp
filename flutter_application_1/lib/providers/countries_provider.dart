import 'package:flutter/material.dart';
import '../models/country.dart';
import '../services/api_service.dart';

class CountriesProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Country> _countries = [];
  List<Country> _filteredCountries = []; // For BON-01 Search
  final Set<String> _favorites = {}; // For BON-02 Favorites

  bool _isLoading = false;
  String? _errorMessage;

  // Getters
  List<Country> get countries => _filteredCountries.isEmpty && _errorMessage == null && !_isLoading && _countries.isNotEmpty ? _countries : _filteredCountries;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  
  // SM-03: Check if a country is favorite
  bool isFavorite(String countryName) => _favorites.contains(countryName);

  // DH-04: Fetch with loading state
  Future<void> fetchCountries() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _countries = await _apiService.getCountries();
      _filteredCountries = _countries;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // BON-01: Search Logic
  void searchCountries(String query) {
    if (query.isEmpty) {
      _filteredCountries = _countries;
    } else {
      _filteredCountries = _countries.where((country) {
        return country.name.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }

  // BON-02: Toggle Favorite
  void toggleFavorite(String countryName) {
    if (_favorites.contains(countryName)) {
      _favorites.remove(countryName);
    } else {
      _favorites.add(countryName);
    }
    notifyListeners();
  }
}