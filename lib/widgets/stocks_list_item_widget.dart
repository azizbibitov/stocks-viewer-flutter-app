import 'package:flutter/material.dart';
import '../models/models.dart';
import 'company_logo_widget.dart';

class StocksListItemWidget extends StatelessWidget {
  final Stock stock;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;

  const StocksListItemWidget({
    super.key,
    required this.stock,
    required this.onTap,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 2,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        leading: CompanyLogoWidget(stock: stock),
        title: _buildTitle(),
        subtitle: _buildSubtitle(),
        trailing: _buildTrailing(),
        onTap: onTap,
      ),
    );
  }

  Widget _buildTitle() {
    return Row(
      children: [
        Text(
          stock.symbol,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Colors.black87,
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: onFavoriteTap,
          child: Icon(
            stock.isFavorite ? Icons.star : Icons.star_border,
            color: stock.isFavorite ? Colors.amber : Colors.grey[400],
            size: 20,
          ),
        ),
      ],
    );
  }

  Widget _buildSubtitle() {
    return Text(
      stock.name,
      style: TextStyle(
        color: Colors.grey[600],
        fontSize: 14,
      ),
    );
  }

  Widget _buildTrailing() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          stock.formattedPrice,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Colors.black87,
          ),
        ),
        Text(
          '${stock.formattedChange} (${stock.formattedChangePercent})',
          style: TextStyle(
            color: stock.isPositive ? Colors.green : Colors.red,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
} 