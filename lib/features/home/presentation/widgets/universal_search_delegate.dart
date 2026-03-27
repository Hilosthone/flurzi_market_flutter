import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

class UniversalSearchDelegate extends SearchDelegate {
  @override
  String get searchFieldLabel => 'Search products, shops, or courses...';

  @override
  ThemeData appBarTheme(BuildContext context) {
    return Theme.of(context).copyWith(
      appBarTheme: const AppBarTheme(backgroundColor: AppColors.surface),
      inputDecorationTheme: const InputDecorationTheme(
        border: InputBorder.none,
        hintStyle: TextStyle(color: AppColors.textSecondary, fontSize: 16),
      ),
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear, color: AppColors.textPrimary),
          onPressed: () => query = '',
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back_ios_new, size: 20, color: AppColors.textPrimary),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    // This is where you'd call your MERN API based on the 'query'
    return Center(
      child: Text(
        "Searching for '$query'...",
        style: const TextStyle(color: AppColors.textSecondary),
      ),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    // Recent searches or trending items
    final suggestions = ["Web Development", "MacBook Pro", "Graphic Design"];

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const Icon(Icons.history, color: AppColors.textSecondary, size: 20),
          title: Text(suggestions[index]),
          onTap: () {
            query = suggestions[index];
            showResults(context);
          },
        );
      },
    );
  }
}