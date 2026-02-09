import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:http/http.dart' as http;
import '../models/show.dart';

// The new fetchShows function that attempts to fetch from the network first,
// and falls back to the local asset if the network call fails.
Future<List<Show>> fetchShows() async {
  try {
    // Attempt to fetch fresh data from the network
    final response = await http.get(Uri.parse('https://api.tvmaze.com/shows')).timeout(const Duration(seconds: 5));
    if (response.statusCode == 200) {
      List jsonData = json.decode(response.body);
      return jsonData.map((e) => Show.fromJson(e)).toList();
    }
  } catch (e) {
    // If the network call fails for any reason (timeout, no connection, etc.),
    // fall through to loading from the local asset.
    print('Network fetch failed: $e. Loading from local assets.');
  }

  // Fallback to loading from the local asset if the network call fails
  try {
    final String response = await rootBundle.loadString('assets/shows.json');
    final data = json.decode(response);
    return (data as List).map((e) => Show.fromJson(e)).toList();
  } catch (e) {
    print('Failed to load shows from local asset: $e');
    throw Exception('Failed to load shows from both network and local assets.');
  }
}
