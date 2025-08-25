import 'package:flutter/material.dart';

class Stock {
  final String symbol;
  final String name;
  final double price;
  final double change;
  final double changePercent;
  final String logo;
  bool isFavorite;

  Stock({
    required this.symbol,
    required this.name,
    required this.price,
    required this.change,
    required this.changePercent,
    required this.logo,
    this.isFavorite = false,
  });

  void toggleFavorite() {
    isFavorite = !isFavorite;
  }

  // Computed properties for display
  bool get isPositive => change >= 0;
  
  String get formattedPrice => '\$${price.toStringAsFixed(2)}';
  
  String get formattedChange => isPositive ? '+${change.toStringAsFixed(2)}' : change.toStringAsFixed(2);
  
  String get formattedChangePercent => '${changePercent.toStringAsFixed(2)}%';

  // Icon data based on symbol (fallback to default icons)
  IconData get iconData {
    switch (symbol.toUpperCase()) {
      case 'AAPL':
        return Icons.apple;
      case 'GOOGL':
        return Icons.g_mobiledata;
      case 'AMZN':
        return Icons.shopping_cart;
      case 'MSFT':
        return Icons.grid_4x4;
      case 'TSLA':
        return Icons.electric_car;
      case 'BAC':
        return Icons.account_balance;
      case 'MA':
        return Icons.credit_card;
      case 'YNDX':
        return Icons.search;
      default:
        return Icons.trending_up;
    }
  }

  // Icon color based on symbol
  Color get iconColor {
    switch (symbol.toUpperCase()) {
      case 'AAPL':
        return Colors.black;
      case 'GOOGL':
        return Colors.white;
      case 'AMZN':
        return Colors.black;
      case 'MSFT':
        return Colors.blue;
      case 'TSLA':
        return Colors.red;
      case 'BAC':
        return Colors.red;
      case 'MA':
        return Colors.black;
      case 'YNDX':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Stock copyWith({
    String? symbol,
    String? name,
    double? price,
    double? change,
    double? changePercent,
    String? logo,
    bool? isFavorite,
  }) {
    return Stock(
      symbol: symbol ?? this.symbol,
      name: name ?? this.name,
      price: price ?? this.price,
      change: change ?? this.change,
      changePercent: changePercent ?? this.changePercent,
      logo: logo ?? this.logo,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'symbol': symbol,
      'name': name,
      'price': price,
      'change': change,
      'changePercent': changePercent,
      'logo': logo,
      'isFavorite': isFavorite,
    };
  }

  factory Stock.fromMap(Map<String, dynamic> map) {
    return Stock(
      symbol: map['symbol'] ?? '',
      name: map['name'] ?? '',
      price: (map['price'] ?? 0.0).toDouble(),
      change: (map['change'] ?? 0.0).toDouble(),
      changePercent: (map['changePercent'] ?? 0.0).toDouble(),
      logo: map['logo'] ?? '',
      isFavorite: map['isFavorite'] ?? false,
    );
  }

  @override
  String toString() {
    return 'Stock(symbol: $symbol, name: $name, price: $price, change: $change, changePercent: $changePercent, isFavorite: $isFavorite)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Stock && other.symbol == symbol;
  }

  @override
  int get hashCode => symbol.hashCode;
} 