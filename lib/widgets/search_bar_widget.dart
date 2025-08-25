import 'package:flutter/material.dart';
import '../constants/constants.dart';

class SearchBarWidget extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final String searchQuery;
  final Function(String) onChanged;
  final Function(String) onSubmitted;
  final VoidCallback onClear;

  const SearchBarWidget({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.searchQuery,
    required this.onChanged,
    required this.onSubmitted,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppConstants.defaultPadding, 
        60, 
        AppConstants.defaultPadding, 
        AppConstants.defaultPadding
      ),
      child: Container(
        height: AppConstants.searchBarHeight,
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(AppConstants.searchBarBorderRadius),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: Row(
          children: [
            const SizedBox(width: 15),
            _buildBackArrow(),
            _buildSearchIcon(),
            _buildTextField(),
            _buildClearButton(),
            const SizedBox(width: 15),
          ],
        ),
      ),
    );
  }

  Widget _buildBackArrow() {
    if (!focusNode.hasFocus) return const SizedBox.shrink();
    
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onClear,
          child: const Icon(
            Icons.arrow_back,
            color: Colors.black,
            size: 20,
          ),
        ),
        const SizedBox(width: 10),
      ],
    );
  }

  Widget _buildSearchIcon() {
    if (focusNode.hasFocus) return const SizedBox.shrink();
    
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.search, color: Colors.grey[600], size: 20),
        const SizedBox(width: 10),
      ],
    );
  }

  Widget _buildTextField() {
    return Expanded(
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        decoration: const InputDecoration(
          hintText: "Find company or ticker",
          border: InputBorder.none,
          hintStyle: TextStyle(
            color: Colors.grey,
            fontSize: 16,
          ),
        ),
        onChanged: onChanged,
        onSubmitted: onSubmitted,
      ),
    );
  }

  Widget _buildClearButton() {
    if (searchQuery.isEmpty) return const SizedBox.shrink();
    
    return GestureDetector(
      onTap: onClear,
      child: Icon(Icons.close, color: Colors.grey[600], size: 20),
    );
  }
} 