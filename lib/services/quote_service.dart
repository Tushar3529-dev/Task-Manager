import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/quote_model.dart';

class QuoteService {
  QuoteService({http.Client? client}) : _client = client ?? http.Client();

  static final Uri _quoteUri = Uri.parse('https://api.quotable.io/random');

  final http.Client _client;

  Future<QuoteModel> fetchRandomQuote() async {
    try {
      final response = await _client
          .get(_quoteUri)
          .timeout(const Duration(seconds: 12));

      if (response.statusCode != 200) {
        throw const QuoteFailure('Could not load a quote right now.');
      }

      final decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) {
        throw const QuoteFailure('Quote response was invalid.');
      }

      final quote = QuoteModel.fromJson(decoded);
      if (quote.content.isEmpty) {
        throw const QuoteFailure('Quote response was empty.');
      }

      return quote;
    } on TimeoutException {
      throw const QuoteFailure('Quote request timed out.');
    } on FormatException {
      throw const QuoteFailure('Quote response was invalid.');
    } on http.ClientException {
      throw const QuoteFailure('Check your internet connection.');
    }
  }
}

class QuoteFailure implements Exception {
  const QuoteFailure(this.message);

  final String message;

  @override
  String toString() => message;
}
