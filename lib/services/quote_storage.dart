import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/quote.dart';

class QuoteStorage {
  static const String _quotesKey = 'saved_quotes';

  static Future<void> saveQuote(Quote quote) async {
    final prefs = await SharedPreferences.getInstance();
    final quotes = await getAllQuotes();

    // Update existing or add new
    final index = quotes.indexWhere((q) => q.id == quote.id);
    if (index != -1) {
      quotes[index] = quote;
    } else {
      quotes.add(quote);
    }

    final jsonList = quotes.map((q) => q.toJson()).toList();
    await prefs.setString(_quotesKey, jsonEncode(jsonList));
  }

  static Future<List<Quote>> getAllQuotes() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_quotesKey);

    if (jsonString == null) return [];

    final List<dynamic> jsonList = jsonDecode(jsonString);
    return jsonList.map((json) => Quote.fromJson(json)).toList();
  }

  static Future<Quote?> getQuote(String id) async {
    final quotes = await getAllQuotes();
    try {
      return quotes.firstWhere((q) => q.id == id);
    } catch (e) {
      return null;
    }
  }

  static Future<void> deleteQuote(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final quotes = await getAllQuotes();
    quotes.removeWhere((q) => q.id == id);

    final jsonList = quotes.map((q) => q.toJson()).toList();
    await prefs.setString(_quotesKey, jsonEncode(jsonList));
  }
}
