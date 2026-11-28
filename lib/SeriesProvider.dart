import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'Series.dart';

class SeriesProvider with ChangeNotifier {
  List<Series> _seriesList = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Series> get seriesList => _seriesList;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchSeries() async {
    const url = 'https://imdb-top-100-movies.p.rapidapi.com/';
    // ponytail: key supplied at build time via --dart-define=RAPIDAPI_KEY=...
    // No credential in source; missing key fails the request cleanly.
    const rapidApiKey = String.fromEnvironment('RAPIDAPI_KEY');
    const headers = {
      'x-rapidapi-key': rapidApiKey,
      'x-rapidapi-host': 'imdb-top-100-movies.p.rapidapi.com',
      'Accept': 'application/json',
    };

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await http.get(Uri.parse(url), headers: headers);
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        _seriesList = data.map((item) => Series.fromJson(item)).toList();
      } else {
        _errorMessage = 'Erreur: ${response.statusCode}';
      }
    } catch (e) {
      _errorMessage = 'Erreur: $e';
    }

    _isLoading = false;
    notifyListeners();
  }
}
