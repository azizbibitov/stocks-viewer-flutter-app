import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/models.dart';

abstract class IApiService {
  Future<List<Stock>> fetchStocks();
}

class ApiService implements IApiService {
  static const String _baseUrl = 'https://mustdev.ru/api';
  static const String _stocksEndpoint = '/stocks.json';

  @override
  Future<List<Stock>> fetchStocks() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl$_stocksEndpoint'),
        headers: {
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json) => Stock.fromMap(json)).toList();
      } else {
        throw Exception('Failed to load stocks: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load stocks: $e');
    }
  }
} 