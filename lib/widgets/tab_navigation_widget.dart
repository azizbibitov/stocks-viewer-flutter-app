import 'package:flutter/material.dart';
import '../constants/constants.dart';

class TabNavigationWidget extends StatelessWidget {
  final int selectedTabIndex;
  final Function(int) onTabSelected;

  const TabNavigationWidget({
    super.key,
    required this.selectedTabIndex,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(
        AppConstants.defaultPadding, 
        0, 
        AppConstants.defaultPadding, 
        AppConstants.defaultPadding
      ),
      child: Row(
        children: [
          _buildTabButton("Stocks", 0),
          const SizedBox(width: 30),
          _buildTabButton("Favourite", 1),
        ],
      ),
    );
  }

  Widget _buildTabButton(String text, int index) {
    return GestureDetector(
      onTap: () => onTabSelected(index),
      child: AnimatedScale(
        duration: AppConstants.scaleAnimationDuration,
        scale: selectedTabIndex == index ? 1.05 : 1.0,
        child: AnimatedDefaultTextStyle(
          duration: AppConstants.tabAnimationDuration,
          curve: Curves.easeInOut,
          style: TextStyle(
            fontSize: selectedTabIndex == index ? 20 : 16,
            fontWeight: selectedTabIndex == index ? FontWeight.bold : FontWeight.normal,
            color: selectedTabIndex == index ? Colors.black : Colors.grey[600],
          ),
          child: Text(text),
        ),
      ),
    );
  }
} 