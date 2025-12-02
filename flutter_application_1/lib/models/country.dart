class Country {
  final String name;
  final String capital;
  final String flagUrl;
  final String region;
  final int population;
  final Map<String, dynamic> languages;

  Country({
    required this.name,
    required this.capital,
    required this.flagUrl,
    required this.region,
    required this.population,
    required this.languages,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    String parsedName = 'Unknown';
    if (json['name'] is String) {
      parsedName = json['name'].toString().trim();
      if (parsedName.isEmpty) parsedName = 'Unknown';
    } else if (json['name'] is Map) {
      parsedName = (json['name']['common'] ?? 'Unknown').toString().trim();
    }

    String parsedCapital = 'No Capital';
    if (json['capital'] is String) {
      final cap = json['capital'].toString().trim();
      if (cap.isNotEmpty) parsedCapital = cap;
    } else if (json['capital'] is List &&
        (json['capital'] as List).isNotEmpty) {
      final cap = (json['capital'] as List).first.toString().trim();
      if (cap.isNotEmpty) parsedCapital = cap;
    }

    String parsedFlag = '';
    if (json['flags'] is String) {
      parsedFlag = json['flags'].toString();
    } else if (json['flags'] is Map) {
      parsedFlag = (json['flags']['png'] ?? json['flags']['svg'] ?? '').toString();
    } else if (json['flag'] is String) {
      parsedFlag = json['flag'].toString();
    }

    int parsedPopulation = 0;
    final dynamic populationData = json['population'];
    if (populationData != null) {
      if (populationData is int) {
        parsedPopulation = populationData;
      } else if (populationData is double) {
        parsedPopulation = populationData.toInt();
      } else if (populationData is String) {
        parsedPopulation = int.tryParse(populationData) ?? 0;
      }
    }

    Map<String, dynamic> parsedLanguages = {};
    final langs = json['languages'];
    if (langs is Map) {
      parsedLanguages = Map<String, dynamic>.from(langs);
    } else if (langs is List) {
      for (final lang in langs) {
        if (lang is Map && lang['name'] != null) {
          parsedLanguages[lang['iso639_1'] ?? lang['name']] = lang['name'];
        }
      }
    }

    return Country(
      name: parsedName,
      capital: parsedCapital,
      flagUrl: parsedFlag,
      region: (json['region'] ?? 'Unknown').toString(),
      population: parsedPopulation,
      languages: parsedLanguages,
    );
  }
}
