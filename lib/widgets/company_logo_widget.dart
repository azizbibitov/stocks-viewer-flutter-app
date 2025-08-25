import 'package:flutter/material.dart';
import '../models/models.dart';

class CompanyLogoWidget extends StatelessWidget {
  final Stock stock;
  final double size;
  final double borderRadius;

  const CompanyLogoWidget({
    super.key,
    required this.stock,
    this.size = 40,
    this.borderRadius = 8,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: _buildImage(),
      ),
    );
  }

Widget _buildImage() {
  final imageUrl = _getImageUrl();

  if (imageUrl != null) {
    return Image.network(
      imageUrl,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) {
          // Image fully loaded
          return child;
        }
        // Still loading → show your custom placeholder
        return _buildLoadingPlaceholder();
      },
      errorBuilder: (context, error, stackTrace) {
        return _buildFallbackIcon();
      },
    );
  }

  return _buildFallbackIcon();
}

  String? _getImageUrl() {
    final symbol = stock.symbol.toUpperCase();
    
    // Use a reliable logo service
    switch (symbol) {
      case 'AAPL':
        return 'https://logo.clearbit.com/apple.com';
      case 'GOOGL':
        return 'https://logo.clearbit.com/google.com';
      case 'AMZN':
        return 'https://logo.clearbit.com/amazon.com';
      case 'MSFT':
        return 'https://logo.clearbit.com/microsoft.com';
      case 'TSLA':
        return 'https://logo.clearbit.com/tesla.com';
      case 'BAC':
        return 'https://logo.clearbit.com/bankofamerica.com';
      case 'MA':
        return 'https://logo.clearbit.com/mastercard.com';
      case 'YNDX':
        return 'https://logo.clearbit.com/yandex.com';
      default:
        // Try to construct a URL based on the symbol
        return 'https://logo.clearbit.com/${symbol.toLowerCase()}.com';
    }
  }

  Widget _buildLoadingPlaceholder() {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Center(
        child: SizedBox(
          width: size * 0.4,
          height: size * 0.4,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(
              Colors.grey[600]!,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFallbackIcon() {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: stock.iconColor,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Icon(
        stock.iconData,
        color: stock.iconColor == Colors.white ? Colors.black : Colors.white,
        size: size * 0.6,
      ),
    );
  }
} 