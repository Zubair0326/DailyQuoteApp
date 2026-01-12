import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/quote.dart';

class QuoteService {
  // Using ZenQuotes API - free and no auth required
  static const String _baseUrl = 'https://zenquotes.io/api';
  
  Future<Quote> getRandomQuote() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/random'),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        if (data.isNotEmpty) {
          return Quote.fromJson(data[0]);
        }
      }
      
      // Fallback quote if API fails
      return Quote(
        text: 'The only way to do great work is to love what you do.',
        author: 'Steve Jobs',
        id: DateTime.now().millisecondsSinceEpoch.toString(),
      );
    } catch (e) {
      // Return fallback quote on error
      return Quote(
        text: 'Believe you can and you\'re halfway there.',
        author: 'Theodore Roosevelt',
        id: DateTime.now().millisecondsSinceEpoch.toString(),
      );
    }
  }

  Future<List<Quote>> getTodayQuote() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/today'),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Quote.fromJson(json)).toList();
      }
      
      return [];
    } catch (e) {
      return [];
    }
  }
}