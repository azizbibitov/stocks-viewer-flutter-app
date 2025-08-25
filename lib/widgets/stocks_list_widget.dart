import 'package:flutter/material.dart';
import '../models/models.dart';
import 'stocks_list_item_widget.dart';

class StocksListWidget extends StatelessWidget {
  final List<Stock> items;
  final Function(String) onFavoriteToggle;
  final Function(String) findOriginalIndex;

  const StocksListWidget({
    super.key,
    required this.items,
    required this.onFavoriteToggle,
    required this.findOriginalIndex,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Center(
        child: Text(
          "No stocks found",
          style: TextStyle(
            fontSize: 18,
            color: Colors.grey,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: items.length,
      itemBuilder: (context, index) {
        final stock = items[index];
        
        return StocksListItemWidget(
          stock: stock,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Tapped on ${stock.symbol}")),
            );
          },
          onFavoriteTap: () {
            final originalIndex = findOriginalIndex(stock.symbol);
            if (originalIndex != -1) {
              onFavoriteToggle(stock.symbol);
            }
          },
        );
      },
    );
  }
} 