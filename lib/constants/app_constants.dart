import 'package:flutter/material.dart';
import '../models/models.dart';

class AppConstants {
  // Search
  static const int maxSearchHistory = 10;
  
  // Popular Requests (based on API symbols)
  static const List<String> popularRequests = [
    'AAPL', 'GOOGL', 'AMZN', 'MSFT', 'TSLA',
    'BAC', 'MA', 'YNDX'
  ];
  
  // Fallback Stock Data (in case API fails)
  static final List<Stock> fallbackStockItems = [
    Stock(
      symbol: "AAPL",
      name: "Apple Inc.",
      price: 131.93,
      change: 0.12,
      changePercent: 0.13,
      logo: "https://mustdev.ru/images/AAPL",
    ),
    Stock(
      symbol: "GOOGL",
      name: "Alphabet Class A",
      price: 1825.00,
      change: 0.12,
      changePercent: 0.13,
      logo: "https://mustdev.ru/images/GOOGL",
    ),
    Stock(
      symbol: "AMZN",
      name: "Amazon.com",
      price: 3204.00,
      change: -0.12,
      changePercent: -0.13,
      logo: "https://mustdev.ru/images/AMZN",
    ),
    Stock(
      symbol: "BAC",
      name: "Bank of America Corp",
      price: 3204.00,
      change: 0.12,
      changePercent: 0.13,
      logo: "https://mustdev.ru/images/BAC",
    ),
    Stock(
      symbol: "MSFT",
      name: "Microsoft Corporation",
      price: 3204.00,
      change: 0.12,
      changePercent: 0.13,
      logo: "https://mustdev.ru/images/MSFT",
    ),
    Stock(
      symbol: "TSLA",
      name: "Tesla Motors",
      price: 3204.00,
      change: 0.12,
      changePercent: 0.13,
      logo: "https://mustdev.ru/images/TSLA",
    ),
    Stock(
      symbol: "MA",
      name: "Mastercard",
      price: 3204.00,
      change: 0.12,
      changePercent: 0.13,
      logo: "https://mustdev.ru/images/MA",
    ),
    Stock(
      symbol: "YNDX",
      name: "Yandex, LLC",
      price: 131.6,
      change: 0.9,
      changePercent: 0.3,
      logo: "https://mustdev.ru/images/YNDX",
    ),
  ];
  
  // Animation Durations
  static const Duration tabAnimationDuration = Duration(milliseconds: 300);
  static const Duration scaleAnimationDuration = Duration(milliseconds: 200);
  
  // Spacing
  static const double defaultPadding = 20.0;
  static const double searchBarHeight = 50.0;
  static const double searchBarBorderRadius = 25.0;
} 